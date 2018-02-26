From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Mon, 26 Feb 2018 13:37:47 +0000
Message-ID: <35569.rc170592539@nixpkgs.nixlore.dev>
In-Reply-To: <35569.rc170564717@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.rc170564717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170592539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20817,4 +20817,6 @@ with pkgs;
>    safeDiscardStringContext = callPackage ../build-support/safe-discard-string-context.nix { };
>  
>    simplehttp2server = callPackage ../servers/simplehttp2server { };
> +
> +  diceware = callPackage ../tools/security/diceware { };

The difference is that you don't have to use `with pythonPackages`, so it's less error-prone.
