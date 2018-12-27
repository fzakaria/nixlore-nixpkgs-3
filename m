From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 15:11:36 +0000
Message-ID: <44086.rc244170534@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc244165802@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc244165802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244170534
X-GitHub-Login: dotlambda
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

Sorry, I did not really look at the patch. Seems like it won't have a meaningful effect on our side. Instead you should update the comment to state that the disabled tests requires German language support for Tesseract.
