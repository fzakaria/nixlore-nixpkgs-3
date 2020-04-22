From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trufflehog: 2.0.97 -> 2.1.11
Date: Wed, 22 Apr 2020 09:21:00 +0000
Message-ID: <85730.rc412817808@nixpkgs.nixlore.dev>
In-Reply-To: <85730@nixpkgs.nixlore.dev>
References: <85730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85730#discussion_r412817808
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25961,7 +25961,9 @@ in
>  
>    tusk = callPackage ../applications/office/tusk { };
>  
> -  trufflehog = callPackage ../tools/security/trufflehog { };
> +  trufflehog = callPackage ../tools/security/trufflehog { 
> +    pythonPackages = python3Packages;

The nix expression is easier to read, if you just use python3Packages within the package.
