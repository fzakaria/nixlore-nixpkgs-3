From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 21:31:47 +0000
Message-ID: <53769.rc246928337@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246895468@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246895468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246928337
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postFixup = ''
> +        for script in "$out"/bin/*; do
> +          wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"
> +        done
> +      '';
> +
> +  buildInputs = [ unzip pkgs.makeWrapper ];

This is funny. I don't understand too much of this either.

In essence, things that you put into `nativeBuildInputs` will be some native utilities that are supposed to run during the build (so they are "native" to the architecture where build executes) and `buildInputs` is for dependencies (in case of cross compilation they will be the ones that were also compiled for the other architecture).
