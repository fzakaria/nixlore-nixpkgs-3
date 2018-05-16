From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:04:06 +0000
Message-ID: <40598.rc188701165@nixpkgs.nixlore.dev>
In-Reply-To: <40598.patch.48ad829ba86c@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.patch.48ad829ba86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188701165
X-GitHub-Login: aszlig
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

Is this also a thing that `shellcheck` has reported or did you just prefer to declare all `local`s at the top of the function?
