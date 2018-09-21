From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pev: init at unstable-2018-07-22
Date: Fri, 21 Sep 2018 16:33:57 +0000
Message-ID: <47138.rc219556743@nixpkgs.nixlore.dev>
In-Reply-To: <47138.patch.4c9898108d74@nixpkgs.nixlore.dev>
References: <47138@nixpkgs.nixlore.dev> <47138.patch.4c9898108d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47138#discussion_r219556743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/pev/default.nix b/pkgs/development/tools/analysis/pev/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    make install prefix=$out
> +  '';
> +
> +  buildPhase = ''
> +    make prefix=$out

```nix
makeFlags = [  "prefix=$(out)" ];
installFlags = [  "prefix=$(out)" ];
```

instead of overriding the build phases.

Are both required or is `installFlags` sufficient?
