From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: Add patch to fix compilation against Lensfun 0.3.2
Date: Fri, 23 Dec 2016 01:28:00 +0000
Message-ID: <21366.rc93722025@nixpkgs.nixlore.dev>
In-Reply-To: <21366.patch.4efd108e60ea@nixpkgs.nixlore.dev>
References: <21366@nixpkgs.nixlore.dev> <21366.patch.4efd108e60ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21366#discussion_r93722025
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, automoc4, boost, shared_desktop_ontologies, cmake
> +{ stdenv, fetchurl, pkgs, automoc4, boost, shared_desktop_ontologies, cmake

You should depend on `fetchpatch` instead of the whole `pkg`.
