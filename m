From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Wed, 27 Dec 2017 02:53:30 +0000
Message-ID: <29558.rc158756438@nixpkgs.nixlore.dev>
In-Reply-To: <29558.patch.bee66be64a5c@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev> <29558.patch.bee66be64a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#discussion_r158756438
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx/unwrapped.nix b/pkgs/tools/inputmethods/fcitx/unwrapped.nix
> @@ -2,29 +2,69 @@
> [...]
>  
> -  src = fetchurl {
> -    url    = "http://download.fcitx-im.org/fcitx/${name}_dict.tar.xz";
> -    sha256 = "0xvcmm4yi7kagf55d0yl3ql5ssbkm9410fwbz3kd988pchichdsk";
> +  src = fetchFromGitHub {
> +    owner = "fcitx";
> +    repo = "fcitx";
> +    rev = "0ee405a59795232c08cf0cc0b1bf20454fc4cb28";

Nit: Prefer stable versions with `patches` when possible, else rename the package to [unstable](https://nixos.org/nixpkgs/manual/#sec-package-naming).
Also the hash seem to have changed:

```
these derivations will be built:
  /nix/store/imslrw5bmqb2xmjg4pxj523vn1hsradq-source.drv
  /nix/store/8kbjdvj2nxpjb5n8isp9j2bqfb3qh3q6-fcitx-4.2.9.5.drv
building path(s) ‘/nix/store/a0cvbp1vpy2yihw29v9d0bjm1q0wj316-source’

trying https://github.com/fcitx/fcitx/archive/0ee405a59795232c08cf0cc0b1bf20454fc4cb28.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   153    0   153    0     0    153      0 --:--:-- --:--:-- --:--:--   171
100 2604k  100 2604k    0     0   520k      0  0:00:05  0:00:05 --:--:--  590k
unpacking source archive /tmp/nix-build-source.drv-0/0ee405a59795232c08cf0cc0b1bf20454fc4cb28.tar.gz
output path ‘/nix/store/a0cvbp1vpy2yihw29v9d0bjm1q0wj316-source’ has r:sha256 hash ‘0rv69bacdvblka85dakz4ldpznrgwj59nqcccp5mkkn1rab4zh1r’ when ‘1j5wqj1zcihf171p3zc8g6sn4xy5jpcxg3wmiqn32cc6226n19kb’ was expected
cannot build derivation ‘/nix/store/8kbjdvj2nxpjb5n8isp9j2bqfb3qh3q6-fcitx-4.2.9.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8kbjdvj2nxpjb5n8isp9j2bqfb3qh3q6-fcitx-4.2.9.5.drv’ failed
```
