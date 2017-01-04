From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 14:12:34 +0000
Message-ID: <21643.rc94588881@nixpkgs.nixlore.dev>
In-Reply-To: <21643.patch.3f499d3fb9d4@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev> <21643.patch.3f499d3fb9d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#discussion_r94588881
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9493,6 +9493,14 @@ in
>  
>    tivodecode = callPackage ../applications/video/tivodecode { };
>  
> +  tix = tix-8_6;
> +
> +  tix-8_6 = callPackage ../development/libraries/tix { };
> +  tix-8_5 = callPackage ../development/libraries/tix {

We only use tix-8_6, so we don't need tix-8_5 and can just use 
```
tix = callPackage ...
```
