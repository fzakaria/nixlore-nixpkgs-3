From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: init 2.1.0
Date: Thu, 16 Aug 2018 21:24:36 +0000
Message-ID: <45102.rc210746691@nixpkgs.nixlore.dev>
In-Reply-To: <45102.rc210517712@nixpkgs.nixlore.dev>
References: <45102@nixpkgs.nixlore.dev> <45102.rc210517712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45102#discussion_r210746691
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/hisat2/default.nix b/pkgs/applications/science/biology/hisat2/default.nix
> @@ -0,0 +1,51 @@
> +{stdenv, fetchFromGitHub, unzip, which, python}:
> +
> +stdenv.mkDerivation rec {
> +  name = "hisat2-${version}";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "infphilo";

I don't think this is any more "official" since they link to both the tarball and their github page for source. I have no strong desire to use github over the tarball, so I've switched to the tarball.
