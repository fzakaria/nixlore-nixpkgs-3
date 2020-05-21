From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: init at 0.1
Date: Thu, 21 May 2020 13:40:18 +0000
Message-ID: <88465.rc428657390@nixpkgs.nixlore.dev>
In-Reply-To: <88465.patch.36124b286177@nixpkgs.nixlore.dev>
References: <88465@nixpkgs.nixlore.dev> <88465.patch.36124b286177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88465#discussion_r428657390
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-update/default.nix b/pkgs/tools/package-management/nix-update/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" (lib.makeBinPath [ nix nix-prefetch ])
> +  ];
> +
> +  checkInputs = [ glibcLocales mypy ];
> +
> +  checkPhase = ''
> +    mypy nix_update

I would drop this. Mypy upgrades sometimes break builds because tests gets more precise. I already run `mypy` in my repository, which means that all releases have been type-checked at some point. If you want a check wether everything works, just run `nix-update --help` as a smoke test.
