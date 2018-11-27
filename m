From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 15:33:07 +0000
Message-ID: <44086.rc236716202@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r236716202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +
> +      # A shell snippet that can be sourced to setup a paperless env
> +      cat > $out/share/paperless/setup-env.sh <<EOF
> +      export PATH=${pythonEnv}/bin:${extraBin}''${PATH:+:}$PATH
> +      export paperlessSrc=$out/share/paperless
> +      EOF
> +
> +      ${optionalString enableTests ''

The following lines belong into `checkPhase`.
