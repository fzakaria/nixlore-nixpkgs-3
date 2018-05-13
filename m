From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sun, 13 May 2018 09:03:54 +0000
Message-ID: <40391.rc187793642@nixpkgs.nixlore.dev>
In-Reply-To: <40391.rc187793595@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.rc187793595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187793642
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21110,6 +21110,8 @@ with pkgs;
>  
>    tup = callPackage ../development/tools/build-managers/tup { };
>  
> +  truffleHog = pythonPackages.callPackage ../tools/security/truffleHog { };

No, this should simply be `callPackage`, and the `trufflehog` expressions then has a parameter `python` instead of the individual Python packages and functions that are needed.
