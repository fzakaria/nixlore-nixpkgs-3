From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: 3.7.4 -> 3.7.5
Date: Sun, 01 Dec 2019 20:13:57 +0000
Message-ID: <73824.rc352369571@nixpkgs.nixlore.dev>
In-Reply-To: <73824.patch.1bfd0114beb1@nixpkgs.nixlore.dev>
References: <73824@nixpkgs.nixlore.dev> <73824.patch.1bfd0114beb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73824#discussion_r352369571
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -46,7 +46,7 @@ with pkgs;
>          inherit hasDistutilsCxxPatch pythonForBuild;
>    };
>  
> -in {
> +in rec {

Why was this `rec` added? It doesn't seem to be necessary and breaks overriding/adding packages in the Python package set in an overlay using `packageOverrides`. The overrides do not end up applied to `python3Packages.python.pkgs`.
