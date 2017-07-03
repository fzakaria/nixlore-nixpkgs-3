From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csmith: init at 2.3.0, pull in Sys::CPU as dependency.
Date: Mon, 03 Jul 2017 19:36:04 +0000
Message-ID: <27095.rc125348203@nixpkgs.nixlore.dev>
In-Reply-To: <27095.patch.050ee80ddb71@nixpkgs.nixlore.dev>
References: <27095@nixpkgs.nixlore.dev> <27095.patch.050ee80ddb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27095#discussion_r125348203
X-GitHub-Login: pSub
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

Maybe I am wrong but those single quotes seem wrong. I guess you mean something like  `--replace '${CSMITH_HOME}/runtime' " $out/include/${name}" \ `
