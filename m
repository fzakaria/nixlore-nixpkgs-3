From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adr-tools: init at 3.0.0
Date: Thu, 21 Mar 2019 22:15:53 +0000
Message-ID: <57901.rc267977692@nixpkgs.nixlore.dev>
In-Reply-To: <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev> <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901#discussion_r267977692
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "adr-tools-${version}";
> +  version = "3.0.0";
> +
> +  src = fetchzip {

We prefer to use `fetchFromGithub`
