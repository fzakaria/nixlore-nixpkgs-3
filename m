From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Sun, 18 Aug 2019 11:02:59 +0000
Message-ID: <66725.rc314979957@nixpkgs.nixlore.dev>
In-Reply-To: <66725.rc314978894@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev> <66725.rc314978894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#discussion_r314979957
X-GitHub-Login: adisbladis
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

It's already only being run on executable files. Is the extra complexity really worth it?
If so I want to see a comment explaining _why_ the implementation is the way it is.
