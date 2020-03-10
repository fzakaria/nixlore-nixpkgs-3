From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Tue, 10 Mar 2020 21:10:59 +0000
Message-ID: <82185.rc390613968@nixpkgs.nixlore.dev>
In-Reply-To: <82185.rc389985674@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev> <82185.rc389985674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#discussion_r390613968
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  fixupPhase = with python3; ''
> +    PYTHONPATH="$PYTHONPATH:$out/${sitePackages}:${anki}"
> +
> +    makeWrapper "${interpreter}" "$out/bin/ankisyncd" \
> +          --set PYTHONPATH $PYTHONPATH \
> +          --add-flags "-m ankisyncd"
> +
> +    makeWrapper "${interpreter}" "$out/bin/ankisyncdctl" \

I think it was probably chosen to be consistent with `systemd`/`systemctl` :)
