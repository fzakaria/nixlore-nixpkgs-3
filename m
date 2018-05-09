From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch restarted X server
Date: Wed, 09 May 2018 12:13:55 +0000
Message-ID: <40218.c387718895@nixpkgs.nixlore.dev>
In-Reply-To: <40218@nixpkgs.nixlore.dev>
References: <40218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40218#issuecomment-387718895
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just added some bogus into:

```
    displayManager = {
      sessionCommands = with pkgs; ''
        # synchronize clipboards
        # bogus added
        ${autocutsel}/bin/autocutsel -s PRIMARY &
      '';
    };

```

and rebuilding shows:

```
nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/26sa766wkvw0q9zgq4az08f2ank14d51-xsession.drv
  /nix/store/wxlkkk23r5pmxghkmsq6hfbzkrncwpk8-desktops.drv
  /nix/store/xpncgy6r3zc454d4wpchs3wxycdchn88-slim.cfg.drv
  /nix/store/yb0gqgjapjq9qvs5nz5dsywagjmrwqgc-unit-display-manager.service.drv
  /nix/store/pc6v9h8if1ph1avc47n7avh4q9vgsw2v-system-units.drv
  /nix/store/cqysvrrqpxhziy01dbcag35ny73vv5ch-etc.drv
  /nix/store/frvbvs0glj49wxs1f6psl7lf4xfsly4n-nixos-system-lenovo-t530-18.09.af55a0c-nixcloud_0aee8ab.drv
building '/nix/store/26sa766wkvw0q9zgq4az08f2ank14d51-xsession.drv'...
building '/nix/store/wxlkkk23r5pmxghkmsq6hfbzkrncwpk8-desktops.drv'...
building '/nix/store/xpncgy6r3zc454d4wpchs3wxycdchn88-slim.cfg.drv'...
building '/nix/store/yb0gqgjapjq9qvs5nz5dsywagjmrwqgc-unit-display-manager.service.drv'...
building '/nix/store/pc6v9h8if1ph1avc47n7avh4q9vgsw2v-system-units.drv'...
building '/nix/store/cqysvrrqpxhziy01dbcag35ny73vv5ch-etc.drv'...
building '/nix/store/frvbvs0glj49wxs1f6psl7lf4xfsly4n-nixos-system-lenovo-t530-18.09.af55a0c-nixcloud_0aee8ab.drv'...
updating GRUB 2 menu...
NOT restarting the following changed units: display-manager.service
activating the configuration...
setting up /etc...
setting up tmpfiles


```
