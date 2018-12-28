From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 28 Dec 2018 22:15:37 +0000
Message-ID: <44086.rc244418004@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc244165802@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc244165802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244418004
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +      cp $src/LICENSE $srcDir
> +    '';
> +
> +    patchPhase = ''
> +      # Remove pytest command arguments for pytest_xdist, which is broken in nixpkgs
> +      sed -i 's/ -n auto//' $srcDir/setup.cfg
> +
> +      # Skip failing test (see Paperless pull request 450)

The German lang support is irrelevant to the test failure.
The patch that fixes the test failure consists of a large `GIT binary patch` that can't be applied with `fetchpatch`.
Because the patch will be included in the next Paperless release, I chose to just skip the test for now.
I've moved the relevant code to `postPatch`: https://github.com/NixOS/nixpkgs/pull/44086/commits/55aa8bda951841b7c87c31cfedb4e2b4a6fe4561
