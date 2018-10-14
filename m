From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 17:24:30 +0000
Message-ID: <48288.rc225001103@nixpkgs.nixlore.dev>
In-Reply-To: <48288.patch.9e348b4613c7@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev> <48288.patch.9e348b4613c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#discussion_r225001103
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/cedille/default.nix b/pkgs/applications/editors/emacs-modes/cedille/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installPhase = ''
> +    install -d $out/share/emacs/site-lisp
> +    install se-mode/*.el se-mode/*.elc $out/share/emacs/site-lisp
> +    install cedille-mode/*.el cedille-mode/*.elc $out/share/emacs/site-lisp
> +    install *.el *.elc $out/share/emacs/site-lisp
> +    substitute $out/share/emacs/site-lisp/cedille-mode.el $out/share/emacs/site-lisp/cedille-mode.el \
> +      --replace /usr/bin/cedille ${cedille}/bin/cedille \

There's `substituteInPlace` for this too
