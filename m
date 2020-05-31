From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] validatePkgConfig: init
Date: Sun, 31 May 2020 15:36:36 +0000
Message-ID: <87866.rc432958559@nixpkgs.nixlore.dev>
In-Reply-To: <87866.patch.13083b1a0129@nixpkgs.nixlore.dev>
References: <87866@nixpkgs.nixlore.dev> <87866.patch.13083b1a0129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87866#discussion_r432958559
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -501,6 +501,10 @@ in
>  
>    iconConvTools = callPackage ../build-support/icon-conv-tools {};
>  
> +  validatePkgConfig = makeSetupHook
> +    { deps = [ findutils pkgconfig ]; }

Can you add a `name` parameter here?

I have been meaning to make that required at some point.
