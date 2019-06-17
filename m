From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: remove 0.26, default to 0.27
Date: Mon, 17 Jun 2019 08:58:56 +0000
Message-ID: <63294.rc294198452@nixpkgs.nixlore.dev>
In-Reply-To: <63294.patch.d4a7a4077804@nixpkgs.nixlore.dev>
References: <63294@nixpkgs.nixlore.dev> <63294.patch.d4a7a4077804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63294#discussion_r294198452
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10506,11 +10504,7 @@ in
> [...]
>    icon-lang = callPackage ../development/interpreters/icon-lang { };
>  
> -  libgit2 = callPackage ../development/libraries/git2 {
> -    inherit (darwin.apple_sdk.frameworks) Security;
> -  };
> -
> -  libgit2_0_27 = callPackage ../development/libraries/git2/0.27.nix {
> +  libgit2 = callPackage ../development/libraries/git2/default.nix {

```suggestion
  libgit2 = callPackage ../development/libraries/git2 {
```
