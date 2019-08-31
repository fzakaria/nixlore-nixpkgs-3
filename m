From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.telega: Add server binary to the default search path
Date: Sat, 31 Aug 2019 15:53:16 +0000
Message-ID: <67833.rc319728407@nixpkgs.nixlore.dev>
In-Reply-To: <67833.patch.e93f6dccfc98@nixpkgs.nixlore.dev>
References: <67833@nixpkgs.nixlore.dev> <67833.patch.e93f6dccfc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67833#discussion_r319728407
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -248,6 +248,11 @@ env NIXPKGS_ALLOW_BROKEN=1 nix-instantiate --show-trace ../../../../ -A emacsPac
>  
>            buildInputs = old.buildInputs ++ [ pkgs.tdlib ];
>  
> +          postPatch = ''
> +            substituteInPlace telega-server.el \
> +              --replace "telega-directory exec-path" "\"$out/bin\" exec-path"

This looks like a bad patch. ```emacsWithPackages``` should add "$out/bin" to your exec-path. I don't think we want to be messing with telega this directly, considering any update might mean the patch breaks thinks.
