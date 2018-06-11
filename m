From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gshogi: init at 0.5.1
Date: Mon, 11 Jun 2018 19:00:57 +0000
Message-ID: <41840.rc194512613@nixpkgs.nixlore.dev>
In-Reply-To: <41840.patch.67fb4b09b8f2@nixpkgs.nixlore.dev>
References: <41840@nixpkgs.nixlore.dev> <41840.patch.67fb4b09b8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41840#discussion_r194512613
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gshogi/default.nix b/pkgs/games/gshogi/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, buildPythonApplication, fetchFromGitHub
> +, gtk3, gobjectIntrospection
> +, wrapGAppsHook, python3Packages }:
> +
> +buildPythonApplication rec {
> +  pname = "gshogi";
> +  version = "0.5.1";
> +  name = "${pname}-${version}";

This line is not necessary for python apps since `name` is derived automatically. Please delete.
