From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Tue, 24 Jul 2018 07:43:52 +0000
Message-ID: <43972.rc204653935@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#discussion_r204653935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -16,16 +16,24 @@ let newPython = python.override {
> [...]
> +    astroid = super.astroid.overridePythonAttrs (oldAttrs: rec {
> +      version = "1.6.5";
> +      disabled = false;
> +      src = oldAttrs.src.override {
> +        inherit version;
> +        sha256 = "fc9b582dba0366e63540982c3944a9230cbc6f303641c51483fa547dcc22393a";
> +      };
> +    });

@FRidh Do you have any idea why this overriding doesn't work?

> astroid-2.0.1 not supported for interpreter python2.7
