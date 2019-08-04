From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: init at 0.9.6
Date: Sun, 04 Aug 2019 07:50:45 +0000
Message-ID: <65853.rc310375148@nixpkgs.nixlore.dev>
In-Reply-To: <65853.rc310367241@nixpkgs.nixlore.dev>
References: <65853@nixpkgs.nixlore.dev> <65853.rc310367241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65853#discussion_r310375148
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sagittarius-scheme/default.nix b/pkgs/development/compilers/sagittarius-scheme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, libiodbc
> +}:
> +
> +let version = "0.9.6";
> +    odbcDeps = if odbc then [ libiodbc ] else [];
> +in stdenv.mkDerivation {
> +  name = "sagittarius-scheme-${version}";
> +  src = fetchurl {

The distribution tarball available includes the auto-generated .c files which are not included in the repository. Building directly from repository require a Sagittarius bootstrap which is not needed if you build from a distribution tarball.

Let me know if this is a good enough excuse to keep it this way.
