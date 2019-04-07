From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove yarn2nix, see #20637
Date: Sun, 07 Apr 2019 08:37:16 +0000
Message-ID: <58424.rc272823902@nixpkgs.nixlore.dev>
In-Reply-To: <58424.patch.0a677c4048b3@nixpkgs.nixlore.dev>
References: <58424@nixpkgs.nixlore.dev> <58424.patch.0a677c4048b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58424#discussion_r272823902
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6513,9 +6513,9 @@ in
>    yaft = callPackage ../applications/misc/yaft { };
>  
>    yarn = callPackage ../development/tools/yarn  { };
> -
> -  yarn2nix = callPackage ../development/tools/yarn2nix { };
> -  inherit (yarn2nix) mkYarnPackage;
> +  
> +  yarn2nix = throw "Use upstream https://github.com/moretea/yarn2nix";

for `yan2nix` binary, why not using

```
  yarn2nix = (callPackage (fetchFromGitHub {
    owner = "moretea";
    repo = "yarn2nix";
    rev = "master";
    sha256 = "1f83cr9qgk95g3571ps644rvgfzv2i4i7532q8pg405s4q5ada3h";
  }) {}).yarn2nix;
```
