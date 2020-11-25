From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 25 Nov 2020 22:06:00 +0000
Message-ID: <75866.rc530666296@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r530666296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/default.nix b/pkgs/development/libraries/libspnav/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  preInstall = "mkdir -p $out/{lib,include}";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://spacenav.sourceforge.net/";
> +    description = "A free, compatible alternative, to the proprietary 3Dconnexion device driver and SDK, for their 3D input devices (called 'space navigator', 'space pilot', 'space traveller', etc)";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.sohalt ];

```suggestion
    maintainers = with maintainers; [ sohalt ];
```
