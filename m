From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magit-annex: provide `external.git`
Date: Tue, 07 Aug 2018 10:46:11 +0000
Message-ID: <44552.rc208182653@nixpkgs.nixlore.dev>
In-Reply-To: <44552.rc208129735@nixpkgs.nixlore.dev>
References: <44552@nixpkgs.nixlore.dev> <44552.rc208129735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44552#discussion_r208182653
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
> @@ -22,6 +22,10 @@ self:
>  
>      super = imported;
>  
> +    addBuildDepends = pkg: xs: pkg.overrideAttrs (attrs: {

Well, personally, I feel like using named abstraction is a better alternative than coding by cut-and-paste---and there are four instances of that cut-and-paste in the file at present.

But if people don't think there's value, then, ehh, whatever.
