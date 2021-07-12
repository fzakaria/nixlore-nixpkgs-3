From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashtop: init at 0.8.23
Date: Mon, 12 Jul 2021 19:18:21 +0000
Message-ID: <86673.rc668191470@nixpkgs.nixlore.dev>
In-Reply-To: <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
References: <86673@nixpkgs.nixlore.dev> <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86673#discussion_r668191470
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bashtop/default.nix b/pkgs/tools/system/bashtop/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "0y6yxm2vmbz0373cfdl6mjh8vhs0r0wcng82n304klx90qxg3ljp";
> +  };
> +
> +  buildInputs = [ bash_5 curl lm_sensors procps sysstat ];
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    install -Dm755 ${pname} $out/bin/${pname}

With [`makeWrapper`](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) you can provide the runtime executable dependencies. You dont' have to add them to `buildInputs`, because that only has the effect of setting some environment variables during the build process; not at runtime.
