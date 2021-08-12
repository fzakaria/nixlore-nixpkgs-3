From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Thu, 12 Aug 2021 10:20:26 +0000
Message-ID: <48140.rc687582779@nixpkgs.nixlore.dev>
In-Reply-To: <48140.patch.1257035316f4@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev> <48140.patch.1257035316f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#discussion_r687582779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole/default.nix b/pkgs/servers/guacamole/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      rev = "7c191d7be0441a1cb64c90ab62d6535f3798eacb";
> +      sha256 = "105zrav6igvj0cvc8208bgp9jffc1w4mvmn3h7mkx6pgam50hnvs";
> +  };
> +  NIX_CFLAGS_COMPILE= [
> +    "-Wno-error=format-truncation"
> +    "-Wno-error=format-overflow"
> +  ];
> +  buildInputs = with stdenv; [ freerdp_legacy freerdp freerdpUnstable autoreconfHook pkgconfig cairo libpng libjpeg_turbo libossp_uuid pango libssh2 libvncserver libpulseaudio openssl libvorbis libwebp libtelnet perl makeWrapper];

```suggestion
  };

  NIX_CFLAGS_COMPILE= [
    "-Wno-error=format-truncation"
    "-Wno-error=format-overflow"
  ];

  buildInputs = with stdenv; [ freerdp_legacy freerdp freerdpUnstable autoreconfHook pkgconfig cairo libpng libjpeg_turbo libossp_uuid pango libssh2 libvncserver libpulseaudio openssl libvorbis libwebp libtelnet perl makeWrapper];
```
