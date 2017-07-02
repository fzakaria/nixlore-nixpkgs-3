From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 02 Jul 2017 09:48:16 +0000
Message-ID: <27006.rc125178647@nixpkgs.nixlore.dev>
In-Reply-To: <27006.r47545995@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.r47545995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125178647
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/sources.nix b/pkgs/applications/science/programming/scyther/sources.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub }:
> +let
> +  versions = map (s: { name = s.rev; } // s) [

We typically provide only a single version. If users want another version, they could override and pass their own `src` in.
