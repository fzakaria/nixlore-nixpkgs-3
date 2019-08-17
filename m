From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Sat, 17 Aug 2019 15:04:48 +0000
Message-ID: <66725.rc314949863@nixpkgs.nixlore.dev>
In-Reply-To: <66725.rc314949634@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev> <66725.rc314949634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#discussion_r314949863
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -212,6 +212,18 @@ isELF() {
>      if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
>  }
>  
> +# Return success if the specified file is an ELF object
> +# and its e_type is ET_EXEC (executable file)
> +isELFExec() {
> +    grep -ao -P '^\177ELF.{11}\x00\x02' "$1" >/dev/null

> That could be also matched with bash regexp support, no?
> I imagine that for large directories relying on bash builtins would be significantly faster then using grep.

I lack the bash foo to do this. Could you provide an example and see if it works?

> Maybe also calling it isELFExecutable or something like that would be less cryptic.

I wanted to map it pretty closely to the actual ELF `e_type` from `elf(5)`, to avoid any ambiguities.
