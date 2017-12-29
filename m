From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaPackages: match version of magit-popup to magit
Date: Fri, 29 Dec 2017 23:42:03 +0000
Message-ID: <33191.rc159111683@nixpkgs.nixlore.dev>
In-Reply-To: <33191.patch.f0f290e6cb6f@nixpkgs.nixlore.dev>
References: <33191@nixpkgs.nixlore.dev> <33191.patch.f0f290e6cb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33191#discussion_r159111683
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -137,6 +137,12 @@ self:
>        # upstream issue: missing file header
>        maxframe = markBroken super.maxframe;
>  
> +      # version of magit-popup needs to match magit
> +      # https://github.com/magit/magit/issues/3286
> +      magit = super.magit.override {
> +        inherit (self.melpaPackages) magit-popup

oops, I see the missing semicolon. Fix coming in a sec.
