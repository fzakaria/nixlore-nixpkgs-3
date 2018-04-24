From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Tue, 24 Apr 2018 19:44:24 +0000
Message-ID: <39420.rc183856618@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc183851739@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc183851739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r183856618
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnl/default.nix b/pkgs/os-specific/linux/libnl/default.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation {
>        sha256 = "0dd7xxikib201i99k2if066hh7gwf2i4ffckrjplq6lr206jn00r";
>      });
>  
> +  enableParallelBuilding = true;

It helps all the time when cross-compiling*!

* not fixing errors but making the rebuild/rebuild/rebuild go a bit faster and reduces the toll on your sanity!
