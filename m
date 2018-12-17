From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicacy: init at 2.1.2
Date: Mon, 17 Dec 2018 10:32:44 +0000
Message-ID: <52409.rc242095709@nixpkgs.nixlore.dev>
In-Reply-To: <52409.patch.9e293b3bdb8f@nixpkgs.nixlore.dev>
References: <52409@nixpkgs.nixlore.dev> <52409.patch.9e293b3bdb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52409#discussion_r242095709
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicacy/default.nix b/pkgs/tools/backup/duplicacy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPhase = ''
> +    cd go/src/${goPackagePath}
> +    go build duplicacy/duplicacy_main.go
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $bin/bin
> +    cp duplicacy_main $bin/bin/duplicacy

```suggestion
    install -D duplicacy_main $bin/bin/duplicacy
```
