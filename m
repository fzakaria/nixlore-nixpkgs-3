From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: broken link update
Date: Sat, 23 Nov 2019 19:48:40 +0000
Message-ID: <73984.r321926229@nixpkgs.nixlore.dev>
In-Reply-To: <73984@nixpkgs.nixlore.dev>
References: <73984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73984#pullrequestreview-321926229
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work for me:
```
# cat test.nix
with import <nixpkgs> { };

fetchurl {
  url =
    "http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg";
  sha256 = "1sggc70rypqwcjwr7ciavw8sczwll16cwqxdxrbw7r2qvy3b0nhx";
}
# nix-build test.nix --option substituters ""
these derivations will be built:
  /nix/store/x76mzld15zspnyf312g52hmxhqz5hqkg-DevSDK_OSX1012.pkg.drv
building '/nix/store/x76mzld15zspnyf312g52hmxhqz5hqkg-DevSDK_OSX1012.pkg.drv'...

trying http://swcdn.apple.com/content/downloads/33/36/041-90419-A_7JJ4H9ZHO2/xs88ob5wjz6riz7g6764twblnvksusg4ps/DevSDK_OSX1012.pkg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 20.4M  100 20.4M    0     0  11.3M      0  0:00:01  0:00:01 --:--:-- 11.3M
hash mismatch in fixed-output derivation '/nix/store/hxgqrabm865wl8nglyp6cw2g858nf0b2-DevSDK_OSX1012.pkg':
  wanted: sha256:1sggc70rypqwcjwr7ciavw8sczwll16cwqxdxrbw7r2qvy3b0nhx
  got:    sha256:13xq34sb7383b37hwy076gnhf96prpk1b4087p87xnwswxbrisih
error: build of '/nix/store/x76mzld15zspnyf312g52hmxhqz5hqkg-DevSDK_OSX1012.pkg.drv' failed
```
