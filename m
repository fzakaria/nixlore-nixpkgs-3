From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magit-annex: provide `external.git`
Date: Tue, 07 Aug 2018 07:47:51 +0000
Message-ID: <44552.rc208129735@nixpkgs.nixlore.dev>
In-Reply-To: <44552.patch.4e4f01a93212@nixpkgs.nixlore.dev>
References: <44552@nixpkgs.nixlore.dev> <44552.patch.4e4f01a93212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44552#discussion_r208129735
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
> @@ -22,6 +22,10 @@ self:
>  
>      super = imported;
>  
> +    addBuildDepends = pkg: xs: pkg.overrideAttrs (attrs: {

Why do we need this `addBuildDepends` abstraction instead of just chaining overrideAttrs?
