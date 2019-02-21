From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-w3m: Update 2013-03-21 -> 2019-02-20
Date: Thu, 21 Feb 2019 09:24:48 +0000
Message-ID: <56133.rc258841611@nixpkgs.nixlore.dev>
In-Reply-To: <56133.patch.deb4d57ff133@nixpkgs.nixlore.dev>
References: <56133@nixpkgs.nixlore.dev> <56133.patch.deb4d57ff133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56133#discussion_r258841611
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/emacs-w3m/default.nix b/pkgs/applications/editors/emacs-modes/emacs-w3m/default.nix
> @@ -1,19 +1,21 @@
> [...]
> +  # looks into .git with the git executable and only does so if
> +  # .git/config is present. Otherwise the build fails.
> +
> +  src = fetchgit {
> +    url = "http://github.com/emacs-w3m/emacs-w3m";
> +    rev = "7fa00f90b3bff8562768d0a15b32012cededcb47";
> +    sha256 = "15q40aqfda40slkgs0fg0svm0x47a98nz81ysxb5nh0kr45ha67i";
> +    leaveDotGit = true;

This can easily break the checksum if git is updated.
Depending on how it uses git. The git binary can be also stubbed out:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/flameshot/default.nix#L26

The melpa version would be also fine. Does it have w3m available automatically?
