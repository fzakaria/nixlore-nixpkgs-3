From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csmith: init at 2.3.0, pull in Sys::CPU as dependency.
Date: Mon, 03 Jul 2017 19:38:18 +0000
Message-ID: <27095.rc125348381@nixpkgs.nixlore.dev>
In-Reply-To: <27095.rc125348203@nixpkgs.nixlore.dev>
References: <27095@nixpkgs.nixlore.dev> <27095.rc125348203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27095#discussion_r125348381
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/csmith/default.nix b/pkgs/development/tools/misc/csmith/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ m4 makeWrapper ];
> +  buildInputs = [ libbsd perl SysCPU ];
> +
> +  postInstall = ''
> +    substituteInPlace $out/bin/compiler_test.pl \
> +      --replace '$CSMITH_HOME/runtime' $out/include/${name} \
> +      --replace ' ''${CSMITH_HOME}/runtime' " $out/include/${name}" \

Basically, but if written that way (`--replace '${CSMITH_HOME}/runtime') Nix will try to substitute for a 'CSMITH_HOME' variable, here I'm basically escaping it so the script actually contains the dollar-sign and brace characters.
