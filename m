From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha24
Date: Sun, 29 Jul 2018 20:58:25 +0000
Message-ID: <43409.rc205986896@nixpkgs.nixlore.dev>
In-Reply-To: <43409.patch.381cb9d0ac58@nixpkgs.nixlore.dev>
References: <43409@nixpkgs.nixlore.dev> <43409.patch.381cb9d0ac58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43409#discussion_r205986896
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp -r data_contrib data_free  $out/keeperrl
> +    wrapProgram $out/bin/keeper \
> +      --run 'mkdir -p $HOME/.keeperrl' \
> +      --run 'cd $HOME/.keeperrl' \
> +      --run "rm data_free || true" \
> +      --run "rm data_contrib || true" \
> +      --run "ln -s $out/keeperrl/data_free ." \
> +      --run "ln -s $out/keeperrl/data_contrib ."

I don't think these hacks are needed anymore. See https://github.com/miki151/keeperrl/issues/376#issuecomment-71612420 and https://github.com/miki151/keeperrl/pull/568
