From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: fix build
Date: Sun, 23 Dec 2018 23:28:04 +0000
Message-ID: <52744.rc243778748@nixpkgs.nixlore.dev>
In-Reply-To: <52744.patch.8934dae2c39a@nixpkgs.nixlore.dev>
References: <52744@nixpkgs.nixlore.dev> <52744.patch.8934dae2c39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52744#discussion_r243778748
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -43,6 +43,19 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # use older `lvm2` source for osquery, the 2.03 sourcetree
> +    # will break osquery due to the lacking header `lvm2app.h`.
> +    #
> +    # https://github.com/NixOS/nixpkgs/pull/51756#issuecomment-446035295
> +    lvm2' = lvm2.overrideAttrs (old: rec {
> +      name = "lvm2-${version}";
> +      version = "2.02.177";

There should also be `2.02.183`, which might be compatible with `osquery`.
