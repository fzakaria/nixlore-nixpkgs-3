From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount can't find systemd-ask-password
Date: Mon, 25 Nov 2019 13:48:02 +0000
Message-ID: <33475.c558163174@nixpkgs.nixlore.dev>
In-Reply-To: <33475@nixpkgs.nixlore.dev>
References: <33475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33475#issuecomment-558163174
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Noticed the same issue just now.~ I was doing something incorrectly like simply forgetting to set the password.

In `nixos/modules/system/boot/systemd.nix` it says

```
# Default path for systemd services.  Should be quite minimal.
          path =
            [ pkgs.coreutils
              pkgs.findutils
              pkgs.gnugrep
              pkgs.gnused
              systemd
            ];
          environment.PATH = config.path;
```
and `systemd` has `systemd-ask-password`.
