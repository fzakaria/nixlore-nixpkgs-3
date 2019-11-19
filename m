From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Tue, 19 Nov 2019 17:15:35 +0000
Message-ID: <73574.rc348057837@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc347939777@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc347939777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348057837
X-GitHub-Login: Mic92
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

For sake of simplicity I would actually prefer gdb not being a script.
Instead I would suggest to compile stdenv.cc.cc.lib as default safe path into gcc: https://sourceware.org/gdb/onlinedocs/gdb/Auto_002dloading-safe-path.html using `--with-auto-load-safe-path`. Since libgcc is a dependency of gdb this would not increase closure size. There might be other packages that could be of interests such as `go` in safe-path. However I would rather put this into a nixos/homemanager module since not everybody uses those.
