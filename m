From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Sun, 17 Nov 2019 18:00:54 +0000
Message-ID: <73574.rc347150085@nixpkgs.nixlore.dev>
In-Reply-To: <73574.patch.a3e008420e8d@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.patch.a3e008420e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r347150085
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10473,7 +10473,9 @@ in
>  
>    bashdb = callPackage ../development/tools/misc/bashdb { };
>  
> -  gdb = callPackage ../development/tools/misc/gdb {
> +  gdb = callPackage ../development/tools/misc/gdb/wrapper.nix { safePaths = [ stdenv.cc.cc.lib ]; };

Should this be renamed to `gdb-wrapped`?
