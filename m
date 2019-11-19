From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Tue, 19 Nov 2019 15:49:59 +0000
Message-ID: <73574.rc348006313@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc347939777@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc347939777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348006313
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/wrapper.nix b/pkgs/development/tools/misc/gdb/wrapper.nix
> @@ -0,0 +1,32 @@
> [...]
> +let
> +  gdb = gdb-unwrapped;
> +in
> +  stdenv.mkDerivation {
> +    name = gdb.name;
> +    buildInputs = [ makeWrapper ];
> +    propagatedBuildInputs = [ gdb ];
> +    propagatedUserEnvPkgs = [ gdb ];

If removed the man-page for gdb is not available. Is there an alternative?
