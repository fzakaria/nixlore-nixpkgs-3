From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashi-ui: init at 1.3.8
Date: Sun, 26 Apr 2020 19:54:17 +0000
Message-ID: <84286.rc415387271@nixpkgs.nixlore.dev>
In-Reply-To: <84286.patch.b987b25c7cdb@nixpkgs.nixlore.dev>
References: <84286@nixpkgs.nixlore.dev> <84286.patch.b987b25c7cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84286#discussion_r415387271
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hashi-ui/default.nix b/pkgs/servers/hashi-ui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    install -m755 -D $src $out/bin/hashi-ui
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/jippi/hashi-ui";
> +    description = "A modern user interface for hashicorp Consul & Nomad";
> +    platforms = platforms.linux;

This should probably be:

```suggestion
    platforms = [ "x86_64-linux" ];
```

since upstream only ships 64 bit releases.
