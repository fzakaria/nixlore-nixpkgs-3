From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdas: init at 0.4.4
Date: Wed, 08 Nov 2017 16:42:29 +0000
Message-ID: <31398.rc149725799@nixpkgs.nixlore.dev>
In-Reply-To: <31398.patch.c18c2d634400@nixpkgs.nixlore.dev>
References: <31398@nixpkgs.nixlore.dev> <31398.patch.c18c2d634400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31398#discussion_r149725799
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpdas/default.nix b/pkgs/tools/audio/mpdas/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1i6i36jd582y3nm5plcrswqljf528hd23whp8zw06hwqnsgca5b6";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ mpd_clientlib curl ];
> +
> +  makeFlags = "DESTDIR= PREFIX=$(out)";

Nitpick: lists are easier to override and offer better semantics:

```
makeFlags = [ "DESTDIR=" "PREFIX=$(out)" ];
```
