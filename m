From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uw-ttyp0: init at 1.3
Date: Thu, 31 Oct 2019 14:51:04 +0000
Message-ID: <72368.rc341182858@nixpkgs.nixlore.dev>
In-Reply-To: <72368.patch.d8f45a8f4d01@nixpkgs.nixlore.dev>
References: <72368@nixpkgs.nixlore.dev> <72368.patch.d8f45a8f4d01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72368#discussion_r341182858
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/uw-ttyp0/default.nix b/pkgs/data/fonts/uw-ttyp0/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p "$fontDir"
> +    mv -t "$fontDir" psf/*.psf
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Monospace bitmap screen fonts for X11";
> +    homepage = http://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/;
> +    license = with licenses; [ bsd3 mit ];

```suggestion
    license = with licenses; [ free mit ];
```

The author talks about the difference between the TTYP0 license and a BSD/MIT in the FAQ. It's not really a big difference in my opinion so I don't have a strong opinion on this but I just suggest it.
