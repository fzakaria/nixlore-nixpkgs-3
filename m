From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv-setup: Add quotes that don't do anything for consistency.
Date: Mon, 24 Jul 2017 17:20:13 +0000
Message-ID: <27614.rc129098739@nixpkgs.nixlore.dev>
In-Reply-To: <27614.rc129097251@nixpkgs.nixlore.dev>
References: <27614@nixpkgs.nixlore.dev> <27614.rc129097251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27614#discussion_r129098739
X-GitHub-Login: edolstra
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

It's a file descriptor, so yes. From the bash manpage:

> Each redirection that may be preceded by a file descriptor number may instead be preceded by a word of the form {varname}.  In this case, for each redirection operator except >&- and <&-, the shell will allocate a file  descriptor  greater than or equal to 10 and assign it to varname.
