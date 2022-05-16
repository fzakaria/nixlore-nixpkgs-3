From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Mon, 16 May 2022 17:05:57 +0000
Message-ID: <3702.c1127919170@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1127919170
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something similar to ↓ would feel cleaner (no lingering processes, everything still under systemd’s control) / acceptable to some:

```nix
{
  systemd.services.my-gnu-screen = let
    me = "NorfairKing"; 
    constantSessionName = "7260c3b2-2e3d-4b22-8f8b-ab87de790446";
  in {
    serviceConfig = {
      User = me;
      Type = "forking";
      Restart = "always";
    };
    wantedBy = [ "multi-user.target" ];
    script = ''
      ${lib.optionalString (me == "root") "export SHELL=${config.users.defaultUserShell}"}
      source ${config.system.build.setEnvironment}
      cd "$HOME"
      exec "$SHELL" --login -c "exec ${pkgs.screen}/bin/screen -S ${constantSessionName} -d -m"
    '';    
  };
}
```
