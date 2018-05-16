From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 16:12:21 +0000
Message-ID: <40598.rc188685132@nixpkgs.nixlore.dev>
In-Reply-To: <40598.rc188673460@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.rc188673460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188685132
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -11,16 +11,13 @@ isExecutable() {
> [...]
> -            fi
> -            shift
> -        done
> -    ' -- {} +
> +    find "$1" -type f | while IFS='' read -r file; do
> +        mimeType="$(file -b -N --mime-type "$file")"
> +        if [ "$mimeType" = application/x-executable \
> +            -o "${mimeType}" = application/x-sharedlib ]; then

Fixed all issues in the file.
