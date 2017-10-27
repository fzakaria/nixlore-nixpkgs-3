From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plexpy: init at 1.4.25
Date: Fri, 27 Oct 2017 11:19:28 +0000
Message-ID: <30847.rc147385754@nixpkgs.nixlore.dev>
In-Reply-To: <30847.patch.e697f10fc4e5@nixpkgs.nixlore.dev>
References: <30847@nixpkgs.nixlore.dev> <30847.patch.e697f10fc4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30847#discussion_r147385754
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plexpy/default.nix b/pkgs/servers/plexpy/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R * $out/
> +
> +    # Remove superfluous Python checks from main script;
> +    # prepend shebang
> +    echo "#!${python}/bin/python" > $out/PlexPy.py

`${python.interpreter}` instead of `${python}/bin/python}`
