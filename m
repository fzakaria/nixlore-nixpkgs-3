From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Sun, 26 Feb 2017 17:06:08 +0000
Message-ID: <20444.rc103110165@nixpkgs.nixlore.dev>
In-Reply-To: <20444.patch.d849c0e2e123@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.patch.d849c0e2e123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r103110165
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9761,6 +9761,10 @@ in
>  
>    leaps = callPackage ../development/tools/leaps { };
>  
> +  ### DEVELOPMENT / JAVA MODULES
> +
> +  javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });

I actually think this should be `callPackages` rather than `callPackage`. The difference is that the former recurses (one level) into the inner attrset and makes the individual derivations there overridable. I think you'll find that in the current setup, `override[Derivation]` won't work on anything inside there.
