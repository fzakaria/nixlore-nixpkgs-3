From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Sun, 24 Nov 2019 23:55:33 +0000
Message-ID: <73957.rc349957642@nixpkgs.nixlore.dev>
In-Reply-To: <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev> <73957.patch.675a89fadea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#discussion_r349957642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  rsync -a --exclude-from=ex utils $out/share/emacs/site-lisp/emacspeak/
> +'';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/tvraman/emacspeak/;
> +    description = "Emacs extension that provides spoken output";
> +    license = licenses.gpl2;
> +    maintainers = [];

do you mind adding yourself as a maintainer? mostly just so you get notified if this gets bumped. Then you can verify that the software still works.
