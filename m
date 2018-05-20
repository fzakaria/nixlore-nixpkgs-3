From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-lurch: init at 0.6.7
Date: Sun, 20 May 2018 01:15:06 +0000
Message-ID: <40795.rc189448572@nixpkgs.nixlore.dev>
In-Reply-To: <40795.patch.3dadae4cd241@nixpkgs.nixlore.dev>
References: <40795@nixpkgs.nixlore.dev> <40795.patch.3dadae4cd241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40795#discussion_r189448572
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-lurch/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-lurch/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, pidgin, minixml, libxml2, sqlite, libgcrypt, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  name = "purple-lurch-0.6.7";
> +  src = fetchFromGitHub {
> +    owner = "gkdr";
> +    repo = "lurch";
> +    rev = "3156e14c2dcf9968438aceb7fda8f82eae6f552d";

Since is a release on upstream github repo, just do "v${version}" instead of specifying rev manually.
