From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal: init at 2.0.5
Date: Thu, 05 Apr 2018 13:30:23 +0000
Message-ID: <38443.rc179461922@nixpkgs.nixlore.dev>
In-Reply-To: <38443.rc179461232@nixpkgs.nixlore.dev>
References: <38443@nixpkgs.nixlore.dev> <38443.rc179461232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38443#discussion_r179461922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pywal/default.nix b/pkgs/misc/pywal/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  preCheck = ''
> +    mkdir tmp
> +    HOME=$PWD/tmp
> +  '';
> +  postCheck = ''
> +    rm -r tmp
> +  '';
> +  propagatedBuildInputs = with pkgs; [ imagemagick feh ] ++ (with py; [ setuptools ]);

if the program uses `imagemagick` or `feh` executables, adding those to `propagatedBuildInputs` will not work except inside a `nix-shell`. Use `makeWrapper` here instead to extend `PATH`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/sbt-extras/default.nix#L29
