From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vultr: init at 1.12.0
Date: Sat, 31 Dec 2016 15:38:59 +0000
Message-ID: <21551.rc94274986@nixpkgs.nixlore.dev>
In-Reply-To: <21551.rc94274936@nixpkgs.nixlore.dev>
References: <21551@nixpkgs.nixlore.dev> <21551.rc94274936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21551#discussion_r94274986
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vultr/default.nix b/pkgs/development/tools/vultr/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "vultr-${version}";
> +  version = "${major}.${minor}.${patch}";
> +  major = "1";
> +  minor = "12";
> +  patch = "0";

OK, I adopted this from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/doctl/default.nix#L5 and thought it was best practice, but I'll change it.
