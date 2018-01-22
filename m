From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Mon, 22 Jan 2018 23:50:54 +0000
Message-ID: <34156.rc163106159@nixpkgs.nixlore.dev>
In-Reply-To: <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.patch.72d675b23cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163106159
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/star/default.nix b/pkgs/applications/science/biology/star/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "star";

Include version into the name attribute. Nix parses package version from name attribute and `version` one has no special meaning.
