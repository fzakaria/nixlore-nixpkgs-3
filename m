From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #65430 from pasqui23/zbd
Date: Thu, 16 Jan 2020 16:09:57 +0000
Message-ID: <65430.rc367508431@nixpkgs.nixlore.dev>
In-Reply-To: <65430.patch.341097c8cf55@nixpkgs.nixlore.dev>
References: <65430@nixpkgs.nixlore.dev> <65430.patch.341097c8cf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65430#discussion_r367508431
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-bd/default.nix b/pkgs/shells/zsh/zsh-bd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "020f8nq86g96cps64hwrskppbh2dapfw2m9np1qbs5pgh16z4fcb";
> +  };
> +
> +  phases = ["installPhase"];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/zsh-bd
> +    cp {${src},$out/share/zsh-bd}/bd.zsh

Then you can also do `cp {.,$out/share/zsh-bd}/bd.zsh` here (untested), since the source is unpacked into the current directory
