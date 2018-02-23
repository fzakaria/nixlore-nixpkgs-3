From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix build with gcc7, incl. libpqxx update
Date: Fri, 23 Feb 2018 15:52:34 +0000
Message-ID: <35125.rc170287810@nixpkgs.nixlore.dev>
In-Reply-To: <35125.rc170221239@nixpkgs.nixlore.dev>
References: <35125@nixpkgs.nixlore.dev> <35125.rc170221239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35125#discussion_r170287810
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
> @@ -79,16 +79,17 @@ in releaseTools.nixBuild rec {
> [...]
> +      }).overrideAttrs (attrs: {
>          src = fetchFromGitHub {
>            owner = "edolstra";
>            repo = "aws-sdk-cpp";
>            rev = "local";
>            sha256 = "1vhgsxkhpai9a7dk38q4r239l6dsz2jvl8hii24c194lsga3g84h";
>          };
> +        patches = attrs.patches or [] ++ [ ./aws-sdk-cpp-gcc7.patch ];

No, it's no longer needed. In fact Hydra doesn't need aws-sdk-cpp at all anymore (https://github.com/NixOS/hydra/commit/3ec73c93e2cdf58750ab183746627892ced55c4f).
