From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sat, 08 Oct 2016 17:15:26 +0000
Message-ID: <19362.rc82506288@nixpkgs.nixlore.dev>
In-Reply-To: <19362.patch.7cf6f46bd13c@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev> <19362.patch.7cf6f46bd13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#discussion_r82506288
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, pidgin, glib, json_glib } :
> +
> +stdenv.mkDerivation rec {
> +  name = "purple-facebook-${version}";
> +  version = "66ee77378d82";

In the case of a commit version should be the date of that commit i.e. probably release in this case(?):

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". - [nixpkgs manual - 10.2. Package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming)

The problem is that these release versions could start with a character while the manual states:

> The version part of the name attribute must start with a digit (following a dash) — e.g., "hello-0.3.1rc2".
