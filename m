From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Wed, 26 Oct 2016 10:31:50 +0000
Message-ID: <19833.rc85093729@nixpkgs.nixlore.dev>
In-Reply-To: <19833.patch.a22c990e3300@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.patch.a22c990e3300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r85093729
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload/default.nix b/pkgs/applications/networking/pyload/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "stable";
> +  name = "pyLoad-" + version;
> +
> +  src = fetchFromGitHub {
> +    owner = "pyload";
> +    repo = "pyload";
> +    rev = "stable";

This has to be a fixed revision, for example a tag / release. In the case of a tag / release, you can also use the tarball.
