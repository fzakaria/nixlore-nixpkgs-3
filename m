From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use unstable melpa for dependencies
Date: Sat, 17 Mar 2018 15:17:42 +0000
Message-ID: <36423.rc175260893@nixpkgs.nixlore.dev>
In-Reply-To: <36423.rc174443313@nixpkgs.nixlore.dev>
References: <36423@nixpkgs.nixlore.dev> <36423.rc174443313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36423#discussion_r175260893
X-GitHub-Login: ttuegel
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

I'm not saying to remove `melpaStablePackages`, I'm saying to stop inheriting everything from it into the default package set.
