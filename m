From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 02 Jul 2017 10:02:23 +0000
Message-ID: <27006.rc125178937@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125178647@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125178647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125178937
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/sources.nix b/pkgs/applications/science/programming/scyther/sources.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub }:
> +let
> +  versions = map (s: { name = s.rev; } // s) [

Heh, yes that is a very valid point, I thought it would be neat if it could be chosen between two releases which very much differ (very comparable to firefox and firefox-esr).

How about this: Getting rid of the `master` version (this can also fix the rev as version in your other comment) and making it possible to override source like all other packages?
