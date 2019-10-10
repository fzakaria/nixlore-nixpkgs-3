From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Thu, 10 Oct 2019 08:38:04 +0000
Message-ID: <70282.rc333394329@nixpkgs.nixlore.dev>
In-Reply-To: <70282.rc333033452@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev> <70282.rc333033452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#discussion_r333394329
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/spring-boot/default.nix b/pkgs/development/tools/spring-boot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    url = "https://repo.spring.io/release/org/springframework/boot/${pname}-cli/${version}.RELEASE/${pname}-cli-${version}.RELEASE-bin.zip";
> +    sha256 = "0shkznvv8abb365pgzfp265ihmf17mqigzzimdkzyp9jrh9kgiqx";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles ];
> +
> +  installPhase = ''
> +    rm bin/spring.bat

By default the pre- and post- hooks are called before and after each phase but won't do anything. [Relevant section of the manual](https://nixos.org/nixpkgs/manual/#sec-stdenv-phases).

When one overrides a phase entirely, it's best practice to keep calling the pre- and post- hooks in case we ever need to use them. If another contributor tries to add a `postInstall` action on this pkg or a subset of pkgs (for whatever reason) then ignoring it would lead to unexpected behavior.
