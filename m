From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Fri, 21 Oct 2016 20:12:05 +0000
Message-ID: <16540.rc84536537@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.ebf963ac6cf7@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.ebf963ac6cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84536537
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
> @@ -0,0 +1,31 @@
> [...]
> +let
> +
> +  SDKSettings = {
> +    CanonicalName = sdkName;
> +    DisplayName = sdkName;
> +    Toolchains = [ toolchainName ];
> +    Version = "10.9";
> +    MaximumDeploymentTarget = "10.9";

I'd aim for 10.10, since that's the version we're using elsewhere. Or if you can pull it in from `MACOSX_DEPLOYMENT_TARGET`, that'd be handy too. Or if not, we could designate a central file in stdenv/darwin/ and perhaps call it target-version.nix, so we can only change it in one place and have it update everywhere.
