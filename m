From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Tue, 10 Mar 2020 21:33:46 +0000
Message-ID: <82185.rc390624518@nixpkgs.nixlore.dev>
In-Reply-To: <82185.rc389985674@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev> <82185.rc389985674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#discussion_r390624518
X-GitHub-Login: matt-snider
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

Ah that makes sense :-)
