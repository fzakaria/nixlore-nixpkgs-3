From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crypto-commons: init at unstable-2019-11-08
Date: Fri, 08 Nov 2019 21:50:21 +0000
Message-ID: <73069.rc344380788@nixpkgs.nixlore.dev>
In-Reply-To: <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
References: <73069@nixpkgs.nixlore.dev> <73069.patch.ab98be76b7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73069#discussion_r344380788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -497,6 +497,8 @@ in {
>  
>    codespell = callPackage ../development/python-modules/codespell { };
>  
> +  crypto-commons = disabledIf (!isPy3k) (callPackage ../development/python-modules/crypto-commons { });

move this into the expression please:
```
  disabled = !isPy3k;
```
```suggestion
  crypto-commons = callPackage ../development/python-modules/crypto-commons { };
```
