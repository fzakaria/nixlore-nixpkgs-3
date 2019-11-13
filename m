From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: fix strict action env
Date: Wed, 13 Nov 2019 11:45:03 +0000
Message-ID: <73309.rc345714487@nixpkgs.nixlore.dev>
In-Reply-To: <73309.rc345699581@nixpkgs.nixlore.dev>
References: <73309@nixpkgs.nixlore.dev> <73309.rc345699581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73309#discussion_r345714487
X-GitHub-Login: guibou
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

Done.
