From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Wed, 03 Jul 2019 02:27:15 +0000
Message-ID: <64221.rc299754582@nixpkgs.nixlore.dev>
In-Reply-To: <64221.patch.a96bab416a39@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev> <64221.patch.a96bab416a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#discussion_r299754582
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -532,6 +532,8 @@ in {
>  
>    logster = callPackage ../development/python-modules/logster { };
>  
> +  loguru = disabledIf (!isPy3k) (callPackage ../development/python-modules/loguru { });

```suggestion
  loguru = callPackage ../development/python-modules/loguru { };
```
