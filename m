From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Sat, 07 Apr 2018 16:16:35 +0000
Message-ID: <38533.rc179920853@nixpkgs.nixlore.dev>
In-Reply-To: <38533.patch.20f18c7d16f3@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.patch.20f18c7d16f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179920853
X-GitHub-Login: infinisil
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

From [the manual](https://duplicati.readthedocs.io/en/latest/04-using-duplicati-from-the-command-line/) I see that the normal command name is `duplicati-cli`, I don't really care about the -cli suffix, but it would be nice for it to be lowercased. (I just struggled trying to run it for 5 minutes before realizing it's upper case in the current version).
