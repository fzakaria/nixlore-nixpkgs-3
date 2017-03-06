From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dvdstyler: init at 3.0.3
Date: Mon, 06 Mar 2017 16:31:58 +0000
Message-ID: <23536.rc104457800@nixpkgs.nixlore.dev>
In-Reply-To: <23536.patch.5f29e15c344a@nixpkgs.nixlore.dev>
References: <23536@nixpkgs.nixlore.dev> <23536.patch.5f29e15c344a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23536#discussion_r104457800
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
>      Scalable Vector Graphics (SVG) files with the wxWidgets toolkit.
>      '';
>      homepage = http://wxsvg.sourceforge.net/;
> -    license = licenses.gpl;
> -    maintainers = [ maintainers.AndersonTorres ];
> -    platforms = platforms.linux;
> +    license = with licenses; gpl2;
> +    maintainers = with  maintainers [ AndersonTorres ];

Should be:

```
maintainers = with maintainers; [ AndersonTorres ];
```
instead
