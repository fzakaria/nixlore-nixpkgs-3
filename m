From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap pkg-config
Date: Wed, 13 May 2020 00:24:30 +0000
Message-ID: <87705.rc424106351@nixpkgs.nixlore.dev>
In-Reply-To: <87705.patch.c71ab32a678a@nixpkgs.nixlore.dev>
References: <87705@nixpkgs.nixlore.dev> <87705.patch.c71ab32a678a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87705#discussion_r424106351
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -91,6 +91,19 @@ let
> [...]
> +      nativeBuildInputs = [ crossPkgs.pkgsBuildHost.pkg-config crossPkgs.pkgsBuildHost.zlib ];
> +      depsBuildTarget = [ crossPkgs.pkgsBuildTarget.pkg-config ];
> +      buildInputs = [ crossPkgs.zlib ];
> +    } ''
> +       mkdir $out
> +       ${crossPkgs.pkgsBuildBuild.pkg-config.targetPrefix}pkg-config --cflags zlib > "$out/for-build"
> +       ${crossPkgs.pkgsBuildHost.pkg-config.targetPrefix}pkg-config --cflags zlib > "$out/for-host"
> +       !diff "$out/for-build" "$out/for-host"

this looks like a mistake
