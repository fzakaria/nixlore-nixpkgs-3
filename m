From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot: init at 2.1.9
Date: Wed, 09 Oct 2019 14:06:40 +0000
Message-ID: <70282.rc333033452@nixpkgs.nixlore.dev>
In-Reply-To: <70282.patch.32113451b7ae@nixpkgs.nixlore.dev>
References: <70282@nixpkgs.nixlore.dev> <70282.patch.32113451b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70282#discussion_r333033452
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

```suggestion
    runHook preInstall
    rm bin/spring.bat
```
