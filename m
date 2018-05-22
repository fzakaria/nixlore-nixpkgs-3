From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove uses of builtins.toPath.
Date: Tue, 22 May 2018 20:48:21 +0000
Message-ID: <40937.rc190047846@nixpkgs.nixlore.dev>
In-Reply-To: <40937.patch.6da6accd303b@nixpkgs.nixlore.dev>
References: <40937@nixpkgs.nixlore.dev> <40937.patch.6da6accd303b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40937#discussion_r190047846
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -35,7 +35,7 @@ let
> 
>    mkUniquePkgs = pkgs: fastUnique (a: b: a < b) # highlighting hack: >
>      # here we deal with those dummy packages needed for hyphenation filtering
> -    (map (p: if lib.isDerivation p then builtins.toPath p else "") pkgs);
> +    (map (p: if lib.isDerivation p then p.outPath else "") pkgs);

@vcunat Can you validate that this is the right thing here?
