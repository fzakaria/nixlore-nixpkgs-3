From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: init at 1.4.0
Date: Thu, 06 Jul 2017 15:59:54 +0000
Message-ID: <27177.rc125942595@nixpkgs.nixlore.dev>
In-Reply-To: <27177.patch.14f208344542@nixpkgs.nixlore.dev>
References: <27177@nixpkgs.nixlore.dev> <27177.patch.14f208344542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27177#discussion_r125942595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ftp/default.nix b/pkgs/development/tools/git-ftp/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, pandoc, man-db }:
> +stdenv.mkDerivation rec {
> +  name = "git-ftp-${version}";
> +  version = "1.4.0";
> +  src = fetchFromGitHub {
> +    owner = "git-ftp";
> +    repo = "git-ftp";
> +    rev = "2c22f5118d61070449532a524db77bf810c13b97";

should be:

```
 rev = version;
```
