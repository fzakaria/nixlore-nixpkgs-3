From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Tue, 06 Aug 2019 16:33:09 +0000
Message-ID: <66187.c518746111@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518746111
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Additionally can you please tell us on which `rev` of nixpkgs you tested this?~

I just created the following VM declaration on `master` (fbc02cd1869893faf97b8c54f678c0e0d56aba96) and `release-19.03` (314e2acfe83827b0946492aa620d8e37f0f29602):

``` nix
{
  xautolock = { pkgs, ... }:
    { imports = [ ./nixos/tests/common/x11.nix ./nixos/tests/common/user-account.nix ];
      services.xserver.displayManager.auto.user = "bob";

      services.xserver.xautolock = {
        enable = true;
        time = 1;
      };
    };
}
```

Without `xlock` installed directly it still works perfectly fine as the store path is used in the systemd unit, not something from `$PATH`.
