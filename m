From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-sh: init at 1.2.6
Date: Wed, 15 Mar 2017 22:39:28 +0000
Message-ID: <23726.rc106300583@nixpkgs.nixlore.dev>
In-Reply-To: <23726.patch.f3bf3a431829@nixpkgs.nixlore.dev>
References: <23726@nixpkgs.nixlore.dev> <23726.patch.f3bf3a431829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23726#discussion_r106300583
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/redo-sh/default.nix b/pkgs/development/tools/build-managers/redo-sh/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  sourceRoot = ".";
> +  installPhase = ''
> +    mkdir -p "$out/share"
> +    mv man "$out/share"
> +    mv bin "$out"
> +    for p in $out/bin/*; do
> +      wrapProgram "$p" --set PATH '$PATH:'"$out/bin"

This can use `--suffix PATH : "$out/bin"`.
