From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Fix CVE-2015-8863 and CVE-2016-4074
Date: Sun, 25 Sep 2016 00:50:54 +0000
Message-ID: <18908.rc80371857@nixpkgs.nixlore.dev>
In-Reply-To: <18908.rc80371142@nixpkgs.nixlore.dev>
References: <18908@nixpkgs.nixlore.dev> <18908.rc80371142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18908#discussion_r80371857
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,33 +1,35 @@
> [...]
> -    name="${baseName}-${version}";
> -    url="https://github.com/stedolan/jq/releases/download/jq-1.5/jq-1.5.tar.gz";
> -    sha256="0g29kyz4ykasdcrb0zmbrp2jqs9kv1wz9swx849i2d1ncknbzln4";
> +{ stdenv, lib, fetchFromGitHub, autoreconfHook,  oniguruma }:
> +
> +stdenv.mkDerivation rec {
> +  name = "jq-${version}";
> +  version = "something";

Sorry, I had pushed an old version by mistake.
