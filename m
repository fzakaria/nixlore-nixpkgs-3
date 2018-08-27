From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 21:38:59 +0000
Message-ID: <45638.rc213124478@nixpkgs.nixlore.dev>
In-Reply-To: <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.patch.d7d7533c1853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213124478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "incron-0.5.12";
> +  src = fetchFromGitHub {
> +    owner = "ar-";
> +    repo = "incron";
> +    rev = "incron-0.5.12";

You can re-use `name` here so that updating is easier.
