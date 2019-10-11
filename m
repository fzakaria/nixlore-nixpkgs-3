From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Fri, 11 Oct 2019 22:17:01 +0000
Message-ID: <70282.rc334191875@nixpkgs.nixlore.dev>
In-Reply-To: <70282.rc333033452@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev> <70282.rc333033452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#discussion_r334191875
X-GitHub-Login: moaxcp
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

I added these changes.
