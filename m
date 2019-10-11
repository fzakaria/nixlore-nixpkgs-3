From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 17:43:12 +0000
Message-ID: <70357.c541158594@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541158594
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning I can confirm, at least in my testing, this change fixes switching plainly and I believe by changing anything else.
So maybe 3.34.1 made a difference here.

I've been testing with
```

{ pkgs, ... }: {
  name = "gnome-gdm-switch";

  nodes = rec {
    machine = { nodes, ... }: {
      imports = [ ./common.nix ];

      environment.etc."other-system".source = nodes.other.config.system.build.toplevel;
    };
    other = { ... }: {
      imports = [ ./common.nix ];
      # Have some different options set to play with
      # services.sysprof.enable = true;
    };
  };

  testScript = {nodes, ...}: let
    originalSystem = nodes.machine.config.system.build.toplevel;
    otherSystem = nodes.other.config.system.build.toplevel;

    # Ensures failures pass through using pipefail, otherwise failing to
    # switch-to-configuration is hidden by the success of `tee`.
    stderrRunner = pkgs.writeScript "stderr-runner" ''
      #! ${pkgs.stdenv.shell}
      set -e
      set -o pipefail
      exec env -i "$@" | tee /dev/stderr
    '';
  in ''
    $machine->succeed("${stderrRunner} ${originalSystem}/bin/switch-to-configuration test");
    $machine->succeed("${stderrRunner} ${otherSystem}/bin/switch-to-configuration test");
  '';
}
```

which is just copied from the switch test, and running `/etc/other-system/bin/switch-to-configuration` with the test interactively.

It's really weird that just running the switch script with no changes before this causes an issue.
Not sure where to pin-point the issue.
