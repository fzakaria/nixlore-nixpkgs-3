From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemacs-magit: needs git at build time
Date: Sun, 14 Apr 2019 17:29:07 +0000
Message-ID: <59451.rc275166495@nixpkgs.nixlore.dev>
In-Reply-To: <59451.rc275162452@nixpkgs.nixlore.dev>
References: <59451@nixpkgs.nixlore.dev> <59451.rc275162452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59451#discussion_r275166495
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -235,6 +235,12 @@ self:
>        # upstream issue: missing file header
>        textmate = markBroken super.textmate;
>  
> +      treemacs-magit = super.treemacs-magit.overrideAttrs (attrs: {
> +        # searches for Git at build time
> +        nativeBuildInputs =
> +          (attrs.nativeBuildInputs or []) ++ [ external.git ];

Either is fine by me
