From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 23 May 2017 13:56:00 +0000
Message-ID: <26021.rc117997943@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.cdc5cf52c1e1@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.cdc5cf52c1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r117997943
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cygwin/rebase-x86_64.sh b/pkgs/stdenv/cygwin/rebase-x86_64.sh
> @@ -1,10 +1,10 @@
> [...]
>  
>  _cygwinFixAutoImageBase() {
> -    if [ "$dontRebase" == 1 ]; then
> +    if [ "$dontRebase" == 1 ] || [ ! -d "$prefix" ]; then
>          return
>      fi
> -    find $out -name "*.dll" | while read DLL; do
> +    find "$prefix" -name "*.dll" -type f | while read DLL; do

Stop it from rebasing linked libs that have already been rebased.
