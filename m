From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bge: init at 3.1
Date: Thu, 29 Sep 2016 12:43:24 +0000
Message-ID: <19073.rc81126559@nixpkgs.nixlore.dev>
In-Reply-To: <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
References: <19073@nixpkgs.nixlore.dev> <19073.patch.e95d939ee348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19073#discussion_r81126559
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bge/default.nix b/pkgs/servers/bge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    } ;
> +    JAVA_HOME = "${jdk}";
> +    shellHook = ''
> +
> +    export PS1="BGE > " '';
> +#    LD_LIBRARY_PATH="${stdenv.cc.cc}/lib64";
> +
> +    buildInputs = [sbt makeWrapper];

can you put the buildInputs before the buildPhase? It makes it easier to reason about the package.
