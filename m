From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Tue, 29 Oct 2019 00:13:26 +0000
Message-ID: <71259.rc339846925@nixpkgs.nixlore.dev>
In-Reply-To: <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r339846925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    url = "http://releases.obins.net/occ/linux/tar/ObinsKit_${version}_x64.tar.gz";
> +    sha256 = "0052m4msslc4k9g3i5vl933cz5q2n1affxhnm433w4apajr8h28h";
> +  };
> +
> +  unpackPhase = ''
> +    tar -xzf $src
> +    export src='ObinsKit_1.1.1_x64'
> +  '';

Why is this needed? I seems you want to make sourceRoot be `ObinsKit_1.1.1_x64` so maybe try
```
sourceRoot = "ObinsKit_${version}_x64";
```

and drop this.
