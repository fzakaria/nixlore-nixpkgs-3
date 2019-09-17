From: "jacobdillon" <jacobdillon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kepubify: init at 2.3.3
Date: Tue, 17 Sep 2019 18:43:57 +0000
Message-ID: <68871.rc325327376@nixpkgs.nixlore.dev>
In-Reply-To: <68871.rc324583550@nixpkgs.nixlore.dev>
References: <68871@nixpkgs.nixlore.dev> <68871.rc324583550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68871#discussion_r325327376
X-GitHub-Login: jacobdillon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kepubify/default.nix b/pkgs/applications/misc/kepubify/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "kepubify";
> +  version = "2.3.3";
> +  rev = "v${version}";

Nope, moved into the `src = fetchFromGithub {` block.
