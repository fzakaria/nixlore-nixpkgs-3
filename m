From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaview: init at 4.7
Date: Thu, 13 Sep 2018 09:48:34 +0000
Message-ID: <46595.rc217324351@nixpkgs.nixlore.dev>
In-Reply-To: <46595.patch.544ceb5b65b3@nixpkgs.nixlore.dev>
References: <46595@nixpkgs.nixlore.dev> <46595.patch.544ceb5b65b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46595#discussion_r217324351
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seaview/default.nix b/pkgs/applications/science/biology/seaview/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchurl, pkgs }:

Please rely on the dependencies (like fltk and libjpeg) directly here, and get rid of the pkgs argument
