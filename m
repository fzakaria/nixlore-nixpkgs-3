From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Tue, 02 Jul 2019 10:01:11 +0000
Message-ID: <63853.rc299403833@nixpkgs.nixlore.dev>
In-Reply-To: <63853.rc298322505@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.rc298322505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r299403833
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "galario-${version}";
> +  version = "1.2.1";
> +
> +  srcs = [
> +    (fetchurl {

`fetchFromGitHub` does not work for multiple sources: all source file are unpacked into the same "source/" directory, so the second file fails to unpack with a permission error.
