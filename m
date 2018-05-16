From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:23:21 +0000
Message-ID: <40598.rc188706895@nixpkgs.nixlore.dev>
In-Reply-To: <40598.rc188701165@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.rc188701165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188706895
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -101,16 +99,11 @@ findDependency() {
>  }
>  
>  autoPatchelfFile() {
> -    local dep rpath="" toPatch="$1"
> +    local dep interpreter missing rpath="" toPatch="$1"

Yes, this was shellcheck's [SC2155](https://github.com/koalaman/shellcheck/wiki/SC2155)
