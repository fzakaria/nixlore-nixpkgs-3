From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Tue, 19 Nov 2019 18:00:34 +0000
Message-ID: <73574.rc348080997@nixpkgs.nixlore.dev>
In-Reply-To: <73574.rc347939777@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev> <73574.rc347939777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#discussion_r348080997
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

@tmplt right, however I personally don't consider this a problem, since I don't attach GDB to random processes and it depends on the libraries to linked to a process what plugins gdb would load. Also I don't quite share the threat model of GDB. If I execute a malicious program the system would be screwed anyway. An malicious gdb plugin does not add much. It would be only a problem if GDB would attach to an untrusted process, which is not what most people do.
