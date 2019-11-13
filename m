From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Wed, 13 Nov 2019 11:10:10 +0000
Message-ID: <73309.rc345699581@nixpkgs.nixlore.dev>
In-Reply-To: <73309.patch.c0a6fc4a561e@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev> <73309.patch.c0a6fc4a561e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#discussion_r345699581
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -396,7 +397,7 @@ stdenv.mkDerivation rec {
>        # So we hardcode it to something useful.
>        substituteInPlace \
>          src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java \
> -        --replace /bin:/usr/bin ${defaultShellPath}
> +        --replace /bin:/usr/bin:/usr/local/bin ${defaultShellPath}

This patches the following line:
https://github.com/bazelbuild/bazel/blob/master/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java#L472

I assume there once was only `/bin:/usr/bin` in there, and it silently regressed because `/usr/local/bin` was introduced too.

To avoid silent regressions in the future, we should use a patch replacing this with a placeholder, and substitute the placeholder before applying the patch, as done in [udisks2](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/udisks/2-default.nix#L22).
