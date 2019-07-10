From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Wed, 10 Jul 2019 21:46:44 +0000
Message-ID: <64565.rc302286038@nixpkgs.nixlore.dev>
In-Reply-To: <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r302286038
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, gawk, gnutar, gnumake, coreutils, gzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kjv";
> +  version = "1.0.0";

Usually you want to keep with versions that they release, if they haven't (like in this case), then just give it the date of the last update
```suggestion
  version = "20190311";
```
