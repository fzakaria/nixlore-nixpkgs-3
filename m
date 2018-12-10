From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Mon, 10 Dec 2018 07:13:30 +0000
Message-ID: <51803.c445709980@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#issuecomment-445709980
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really excited to see iwd being used, thanks for your work!

I gave this a try, cherry-picked your commit on top of release-18.09 applied, and tried switching my system to it, Nix complains about `wpa_supplicant-nl80211@.service` existing twice now:

```
these derivations will be built:
  /nix/store/jh8hmdmb9ciqjz7675gh22i12qn4q55c-system-units.drv
  /nix/store/mr4nbpkbm1360ly4azxnvsz69qgbxjrw-etc.drv
  /nix/store/w87jzhg454glgmxvv7s8bg8hwj7gzyd1-nixos-system-tp.flokli.de-18.09.git.722868e20caM.drv
building '/nix/store/jh8hmdmb9ciqjz7675gh22i12qn4q55c-system-units.drv'...
ln: failed to create symbolic link '/nix/store/jhv1q8nznmwfyqg2ysjwnxwfy58aj52g-system-units/wpa_supplicant-nl80211@.service': File exists
builder for '/nix/store/jh8hmdmb9ciqjz7675gh22i12qn4q55c-system-units.drv' failed with exit code 1
cannot build derivation '/nix/store/mr4nbpkbm1360ly4azxnvsz69qgbxjrw-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w87jzhg454glgmxvv7s8bg8hwj7gzyd1-nixos-system-tp.flokli.de-18.09.git.722868e20caM.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w87jzhg454glgmxvv7s8bg8hwj7gzyd1-nixos-system-tp.flokli.de-18.09.git.722868e20caM.drv' failed
```

reverting your commit gets it to build again, so this gets introduced by your commit :-/
