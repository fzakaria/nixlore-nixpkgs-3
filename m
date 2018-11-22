From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Thu, 22 Nov 2018 11:24:52 +0000
Message-ID: <50898.rc235690926@nixpkgs.nixlore.dev>
In-Reply-To: <50898.patch.32a47646a2c7@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.patch.32a47646a2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235690926
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22952,6 +22952,9 @@ with pkgs;
>  
>    tsung = callPackage ../applications/networking/tsung {};
>  
> +  mididings = python3Packages.callPackage ../development/python-modules/mididings { };

needs to be moved to `python-packages.nix`. Note for use as an application you could put here 
```
mididings = with python3Packages; toPythonApplication mididings;
```
