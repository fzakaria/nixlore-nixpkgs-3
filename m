From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: use isScript to safely check for shebang start
Date: Fri, 28 Sep 2018 15:04:57 +0000
Message-ID: <47446.rc221284926@nixpkgs.nixlore.dev>
In-Reply-To: <47446.rc221158372@nixpkgs.nixlore.dev>
References: <47446@nixpkgs.nixlore.dev> <47446.rc221158372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47446#discussion_r221284926
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -19,9 +19,8 @@ patchShebangs() {
>      local newInterpreterLine
>  
>      find "$dir" -type f -perm -0100 | while read f; do
> -        if [ "$(head -1 "$f" | head -c+2)" != '#!' ]; then
> -            # missing shebang => not a script
> -            continue
> +        if ! isScript "$f"; then

Although I personally find `isScript "$f" || continue` more readable.
