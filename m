From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Giada: initialize at 0.15.4
Date: Mon, 25 Mar 2019 10:56:25 +0000
Message-ID: <58233.rc268584325@nixpkgs.nixlore.dev>
In-Reply-To: <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev> <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233#discussion_r268584325
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    xorg.libXcursor
> +    xorg.libXinerama
> +    libjack2
> +    alsaLib
> +    libpulseaudio
> +  ];
> +
> +  buildPhase = ''

You should not be overriding phases unless you know what you are doing. It breaks many features of generic builder like pre/post phase hooks and `configureFlags`.

Instead you should use

```nix
preConfigure = ''
  ${stdenv.shell} ./autogen.sh
'';

configureFlags = [
  "--target=linux"
];
```

The generic builder will take care of running `configure`, `make` and `make install`.

You can also try adding `doCheck = true` to run `make check`.

Also do not forget to add `--enable-system-catch` to `configureFlags`, see https://www.giadamusic.com/documentation-compiling-from-source
