From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Thu, 22 Aug 2019 05:13:17 +0000
Message-ID: <65619.rc316498806@nixpkgs.nixlore.dev>
In-Reply-To: <65619.patch.479011b30148@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.patch.479011b30148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r316498806
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ zlib gcc ];
> +
> +  preBuild = ''
> +  cd core
> +  # These object files were committed into the git repo, perhaps accidentally
> +  rm -f aiger.o
> +  rm -f aiger.o_32
> +  gcc -g -O3 -c aiger.c

Why not use make as per documentation?
