From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orgit: add git to native build inputs
Date: Sat, 21 Jul 2018 15:57:29 +0000
Message-ID: <43901.rc204214234@nixpkgs.nixlore.dev>
In-Reply-To: <43901.rc204214000@nixpkgs.nixlore.dev>
References: <43901@nixpkgs.nixlore.dev> <43901.rc204214000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43901#discussion_r204214234
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -151,6 +151,13 @@ self:
>        # missing OCaml
>        ocp-indent = markBroken super.ocp-indent;
>  
> +      orgit =
> +        (super.orgit.overrideAttrs (attrs: {
> +          # searches for Git at build time

afaik it calls only magit-commands and not git directly. Is it maybe a magit input propagation issue?
