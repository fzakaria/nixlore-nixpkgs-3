From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udis86: init at 1.7.2
Date: Mon, 05 Aug 2019 18:22:52 +0000
Message-ID: <66099.rc310732408@nixpkgs.nixlore.dev>
In-Reply-To: <66099.patch.09781e81c315@nixpkgs.nixlore.dev>
References: <66099@nixpkgs.nixlore.dev> <66099.patch.09781e81c315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66099#discussion_r310732408
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, autoreconfHook, python }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "udis86";
> +  version = "1.7.2";
> +
> +  src = fetchurl {

to enable automatic updates:
```suggestion
  src = fetchFromGitHub {
    owner = "vmt";
    repo = "udis86";
    rev = "v${version}";
```
