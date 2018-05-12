From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 04:25:34 +0000
Message-ID: <40391.rc187763914@nixpkgs.nixlore.dev>
In-Reply-To: <40391.patch.3fc1694e8ae7@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.patch.3fc1694e8ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187763914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21110,6 +21110,8 @@ with pkgs;
>  
>    tup = callPackage ../development/tools/build-managers/tup { };
>  
> +  truffleHog = python3.pkgs.callPackage ../tools/security/truffleHog { };

Please pass `python3` or `python3Packages` as an argument instead. This will allow overriding of specific dependencies' versions if necessary.
