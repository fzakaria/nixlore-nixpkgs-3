From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:00:27 +0000
Message-ID: <66601.rc319744571@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r282328798@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r282328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319744571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,43 @@ self: super:
> [...]
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/37a36a6b5b887d5c5a17a6931ceba8ad5d1bb6d5.patch";
> +            sha256 = "1q518hwzi7ry4xzydvsghnyb3iz175iwbzqqml1q2s2v5mrc0qjz";
> +          })
> +
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/8b67ec7cc6fda243480a5a8ca118b66242f3eb2c.patch";
> +            sha256 = "1l29x87vppfwkr2lhijwvypp1ccsfgd9kwx4dk0mskdalspfc2bd";

hash mismatch in fixed-output derivation '/nix/store/1p2n4apzvn6s66h9l91s0fcssxvg1sma-8b67ec7cc6fda243480a5a8ca118b66242f3eb2c.patch':
  wanted: sha256:1l29x87vppfwkr2lhijwvypp1ccsfgd9kwx4dk0mskdalspfc2bd
  got:    sha256:03h2djzqwl017icxbjjnpxq2zcg14ld78jw60ajnikcy5npdrzqh
