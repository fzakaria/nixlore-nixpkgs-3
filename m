From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.gcovr: Fix build
Date: Tue, 05 Mar 2019 07:26:30 +0000
Message-ID: <56851.rc262373512@nixpkgs.nixlore.dev>
In-Reply-To: <56851.patch.f10b0c6f8ca8@nixpkgs.nixlore.dev>
References: <56851@nixpkgs.nixlore.dev> <56851.patch.f10b0c6f8ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56851#discussion_r262373512
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9916,6 +9916,8 @@ in
>  
>    gcab = callPackage ../development/libraries/gcab { };
>  
> +  gcovr = with pythonPackages; toPythonApplication gcovr;

```suggestion
  gcovr = with python3Packages; toPythonApplication gcovr;
```
