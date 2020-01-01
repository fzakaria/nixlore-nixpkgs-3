From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added micronucleus
Date: Wed, 01 Jan 2020 17:54:52 +0000
Message-ID: <76621.rc362335357@nixpkgs.nixlore.dev>
In-Reply-To: <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
References: <76621@nixpkgs.nixlore.dev> <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76621#discussion_r362335357
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/micronucleus/default.nix b/pkgs/development/tools/misc/micronucleus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +   pname = "micronucleus";
> +   version = "2.04";
> +   src = fetchFromGitHub {
> +     owner = "micronucleus";
> +     repo = "micronucleus";
> +     rev = "29317ea0c5b55b704a42ad318c52945cf3e2359e";

You might be able to just set `rev = version;` it's a proper tag.
