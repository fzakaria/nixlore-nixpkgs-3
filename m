From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 15:12:54 +0000
Message-ID: <61146.rc282113313@nixpkgs.nixlore.dev>
In-Reply-To: <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev> <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#discussion_r282113313
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9203,6 +9203,8 @@ in
>  
>    kati = callPackage ../development/tools/build-managers/kati { };
>  
> +  kcc = callPackage ../applications/graphics/kcc { };

```suggestion
  kcc = python3Packages.callPackage ../applications/graphics/kcc { };
```

Then you don't need to use `python3Packages` at all in the derivation and can take the python dependencies directly as argument.
