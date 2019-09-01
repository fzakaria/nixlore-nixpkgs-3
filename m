From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 06:00:47 +0000
Message-ID: <66601.rc319744578@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r282328798@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r282328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319744578
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,43 @@ self: super:
> [...]
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/8b67ec7cc6fda243480a5a8ca118b66242f3eb2c.patch";
> +            sha256 = "1l29x87vppfwkr2lhijwvypp1ccsfgd9kwx4dk0mskdalspfc2bd";
> +          })
> +
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/56c0a71fdd94a008e5d746261f70a713c4767f93.patch";
> +            sha256 = "177cgpz4w5b46p5pa81p9fnyzqvsb4ji7yfnbkb8n3clw3mpp9iz";

hash mismatch in fixed-output derivation '/nix/store/l6w9k8bx7b46j1q7rf695x86dmja00aj-56c0a71fdd94a008e5d746261f70a713c4767f93.patch':
  wanted: sha256:177cgpz4w5b46p5pa81p9fnyzqvsb4ji7yfnbkb8n3clw3mpp9iz
  got:    sha256:1dkkscyy0kz6pal5rf7z2cvkix38j3nfpjh4d497irsh5gy06igy
