From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha24
Date: Sat, 26 Oct 2019 21:20:29 +0000
Message-ID: <43409.rc339316288@nixpkgs.nixlore.dev>
In-Reply-To: <43409.rc205986896@nixpkgs.nixlore.dev>
References: <43409@nixpkgs.nixlore.dev> <43409.rc205986896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43409#discussion_r339316288
X-GitHub-Login: rardiol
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

Changed it for both DATA_DIR and USER_DIR. I just wonder where should be a note somewhere for users explaining what to do if they have the paid data dir.
