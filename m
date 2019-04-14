From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemacs-magit: needs git at build time
Date: Sun, 14 Apr 2019 15:53:13 +0000
Message-ID: <59451.rc275162925@nixpkgs.nixlore.dev>
In-Reply-To: <59451.rc275162452@nixpkgs.nixlore.dev>
References: <59451@nixpkgs.nixlore.dev> <59451.rc275162452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59451#discussion_r275162925
X-GitHub-Login: liff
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

This was just copied from the other overrides that [use the extra parenthesis](https://github.com/NixOS/nixpkgs/blob/6ec937ee839b06ffaa122acce6f48dbc44e47721/pkgs/applications/editors/emacs-modes/melpa-packages.nix#L135). In the interest of consistency, should I keep the parens in this case or remove them from the other overrides as well?
