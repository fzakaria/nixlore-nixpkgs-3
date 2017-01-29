From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bashdb: init at 4.4-0.92
Date: Sun, 29 Jan 2017 20:08:16 +0000
Message-ID: <22275.rc98361759@nixpkgs.nixlore.dev>
In-Reply-To: <22275.patch.7415f2ddb720@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev> <22275.patch.7415f2ddb720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275#discussion_r98361759
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,10 +1,15 @@
>  { stdenv, fetchurl }:
>  
> +let
> +  basename = "bashdb-4.4-0.92";

If you make the attrset passed to `mkDerivation` recursive, you can inline this, as in
```
stdenv.mkDerivation rec {
  name = "...";
   src = {
     url = ".../${name}.tar.bz2";
   }
}
```
