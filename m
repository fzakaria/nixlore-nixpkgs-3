From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv-setup: Add quotes that don't do anything for consistency.
Date: Mon, 24 Jul 2017 17:14:43 +0000
Message-ID: <27614.rc129097251@nixpkgs.nixlore.dev>
In-Reply-To: <27614.patch.34c0ba498c47@nixpkgs.nixlore.dev>
References: <27614@nixpkgs.nixlore.dev> <27614.patch.34c0ba498c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27614#discussion_r129097251
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -182,31 +182,31 @@ _addRpathPrefix() {
> [...]
>  isELF() {
> -    local fn=$1
> +    local fn="$1"
>      local fd
>      local magic
>      exec {fd}< "$fn"
> -    read -r -n 4 -u $fd magic
> +    read -r -n 4 -u "$fd" magic

I don't even know what that `exec {fd}< "$fn"` means. Is `fd` guaranteed to have no spaces here?
