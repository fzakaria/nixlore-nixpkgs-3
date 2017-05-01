From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcml: init -> 0.9.5
Date: Mon, 01 May 2017 16:07:46 +0000
Message-ID: <25395.rc114146983@nixpkgs.nixlore.dev>
In-Reply-To: <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
References: <25395@nixpkgs.nixlore.dev> <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25395#discussion_r114146983
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/srcml/default.nix b/pkgs/applications/version-management/srcml/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "srcml";
> +  version = "0.9.5";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "http://www.sdml.cs.kent.edu/lmcrs/srcML-src.tar.gz";

This url does not look stable (newer releases will replace the archive), because it does not contain a version number. Is there a different source we can rely on?
