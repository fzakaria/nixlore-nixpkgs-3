From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 16:12:54 +0000
Message-ID: <40598.rc188685283@nixpkgs.nixlore.dev>
In-Reply-To: <40598.rc188674147@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.rc188674147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188685283
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -156,6 +151,14 @@ autoPatchelf() {
>      cachedDependencies+=(
>          $(find "$prefix" \! -type d \( -name '*.so' -o -name '*.so.*' \))
>      )
> +    # Also add all runtime dependencies
> +    if [ -n "$runtimeDependencies" ]; then

It can be defined in your derivation. Some CUDA derivation uses it iirc.
