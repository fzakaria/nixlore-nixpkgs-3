From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Sat, 07 Apr 2018 16:59:36 +0000
Message-ID: <38533.rc179922215@nixpkgs.nixlore.dev>
In-Reply-To: <38533.rc179920853@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.rc179920853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179922215
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicati/default.nix b/pkgs/tools/backup/duplicati/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/${name}}
> +    cp -r * $out/share/${name}/.
> +    makeWrapper "${mono}/bin/mono" $out/bin/Duplicati \

The idea was to make it work like the [AUR package](https://aur.archlinux.org/packages/duplicati-latest/), which means a service run in a systemd unit and listen on port 8200. All the configuration is then made in the web UI.

But you are right, I should add the duplicati-cli
