From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use unstable melpa for dependencies
Date: Wed, 14 Mar 2018 15:59:31 +0000
Message-ID: <36423.rc174512999@nixpkgs.nixlore.dev>
In-Reply-To: <36423.rc174443313@nixpkgs.nixlore.dev>
References: <36423@nixpkgs.nixlore.dev> <36423.rc174443313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36423#discussion_r174512999
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
> @@ -385,9 +385,9 @@ let
>  in
>    lib.makeScope newScope (self:
>      {}
> -    // melpaPackages self
>      // elpaPackages self
>      // melpaStablePackages self

The issue is some people might be using the ```nixpkgs.emacsPackagesNg.melpaStablePackages``` attribute set. This will at least preserve that for them until a better solution can be found.
