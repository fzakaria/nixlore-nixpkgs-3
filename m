From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Fri, 16 Aug 2019 19:56:48 +0000
Message-ID: <66725.rc314869358@nixpkgs.nixlore.dev>
In-Reply-To: <66725.rc314817896@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev> <66725.rc314817896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#discussion_r314869358
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -212,6 +212,14 @@ isELF() {
> [...]
>  }
>  
> +isELFExec() {
> +  grep -ao -P '^\177ELF.{11}\x00\x02' "$1" >/dev/null
> +}
> +
> +isELFDyn() {
> +  grep -ao -P '^\177ELF.{11}\x00\x03' "$1" >/dev/null

This means we don't care about the 11 bytes following the ELF header (which is 4 bytes).
