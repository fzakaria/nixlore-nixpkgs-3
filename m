From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 15:39:18 +0000
Message-ID: <40598.rc188673460@nixpkgs.nixlore.dev>
In-Reply-To: <40598.patch.48ad829ba86c@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.patch.48ad829ba86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188673460
X-GitHub-Login: Ericson2314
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

While we're at it, try running https://github.com/koalaman/shellcheck, it's in nixpkgs. I think it will complain about the `-o` being non-standard. It should also find other useful things.
