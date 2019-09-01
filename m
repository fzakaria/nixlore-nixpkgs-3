From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Sun, 01 Sep 2019 05:59:43 +0000
Message-ID: <66601.rc319744536@nixpkgs.nixlore.dev>
In-Reply-To: <66601.r282328798@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev> <66601.r282328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r319744536
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,43 @@ self: super:
> [...]
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/7f962c70b6d9c346477f23f6c15211e749110078.patch";
> +            sha256 = "196nzhw4wipz6a57j1k6wrp4j80z1fq4fpqhw3xcc1mb3yy24pf6";
> +          })
> +
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/37a36a6b5b887d5c5a17a6931ceba8ad5d1bb6d5.patch";
> +            sha256 = "1q518hwzi7ry4xzydvsghnyb3iz175iwbzqqml1q2s2v5mrc0qjz";

hash mismatch in fixed-output derivation '/nix/store/k47ah09j7kypqr7hdrrl7yyxamrq1lqk-37a36a6b5b887d5c5a17a6931ceba8ad5d1bb6d5.patch':
  wanted: sha256:1q518hwzi7ry4xzydvsghnyb3iz175iwbzqqml1q2s2v5mrc0qjz
  got:    sha256:05zrgxwg1sgg5la2fcdnwqbd887sn0lswggx5gybb3cyhjksyzql
