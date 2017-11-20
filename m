From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add texmacsDarwin
Date: Mon, 20 Nov 2017 23:54:30 +0000
Message-ID: <31875.rc152144970@nixpkgs.nixlore.dev>
In-Reply-To: <31875.patch.41991e09adc7@nixpkgs.nixlore.dev>
References: <31875@nixpkgs.nixlore.dev> <31875.patch.41991e09adc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31875#discussion_r152144970
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4661,6 +4661,12 @@ with pkgs;
>      extraFonts = true;
>    };
>  
> +  texmacsDarwin = callPackage ../applications/editors/texmacs/darwin.nix {

How about doing an if else block with texmacs above. I think we do it somewhere else. Something like:

```
texmacs = if stdenv.isDarwin then callPackage ...
          else callPackage ...;
```
