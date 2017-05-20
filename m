From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 06:35:29 +0000
Message-ID: <25907.rc117603398@nixpkgs.nixlore.dev>
In-Reply-To: <25907.patch.3f2c22ac8098@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.patch.3f2c22ac8098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117603398
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/passopolis/default.nix b/pkgs/servers/passopolis/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, antBuild, fetchgit, git, python }:
> +
> +let
> +  version = "b827b3a6176e050deb729009676fad7e86e5393a";
> +in antBuild {
> +  name = "passopolis-${version}";

We usually use `passopolis-unstable-<year>-<month>-<day>` here as it is more meaningful then a commit hash (where the date is the date of the commit).
