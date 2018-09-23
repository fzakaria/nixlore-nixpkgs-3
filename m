From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 21:40:54 +0000
Message-ID: <47222.rc219712536@nixpkgs.nixlore.dev>
In-Reply-To: <47222.rc219709538@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev> <47222.rc219709538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#discussion_r219712536
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -167,9 +153,14 @@ autoPatchelf() {
>      # findDependency outside of this, the dependency cache needs to be rebuilt
>      # from scratch, so keep this in mind if you want to run findDependency
>      # outside of this function.
> -    findElfs "$prefix" | while read -r elffile; do
> -        autoPatchelfFile "$elffile"
> -    done
> +    while IFS= read -r -d $'\0' file; do

Ah, you're right, otherwise it's trimmed by `IFS`.
