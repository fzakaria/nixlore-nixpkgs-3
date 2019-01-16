From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: 8.191 -> 8.201; no longer depend on requireFile
Date: Wed, 16 Jan 2019 12:40:12 +0000
Message-ID: <54044.rc248265104@nixpkgs.nixlore.dev>
In-Reply-To: <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
References: <54044@nixpkgs.nixlore.dev> <54044.patch.1dc706f0601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54044#discussion_r248265104
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
> @@ -36,24 +37,33 @@
> [...]
>      i686-linux    = "i386";
>      x86_64-linux  = "amd64";
>      armv7l-linux  = "arm";
>      aarch64-linux = "aarch64";
> -  }.${stdenv.hostPlatform.system};
> +  };
> +
> +  architecture = architectures.${stdenv.hostPlatform.system};

I do admit `architecture` is a bad name, but adding `architectures` too makes this more confusing. maybe something like `architecturesMap`, if we really need it (see below)?
