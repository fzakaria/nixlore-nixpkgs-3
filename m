From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: Include documentation and allow for ODBC
Date: Sun, 17 Nov 2019 22:10:01 +0000
Message-ID: <71373.rc347162891@nixpkgs.nixlore.dev>
In-Reply-To: <71373.patch.8ab3003298dd@nixpkgs.nixlore.dev>
References: <71373@nixpkgs.nixlore.dev> <71373.patch.8ab3003298dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71373#discussion_r347162891
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edbrowse/default.nix b/pkgs/applications/editors/edbrowse/default.nix
> @@ -38,9 +60,9 @@ stdenv.mkDerivation rec {
> [...]
>        edbrowse can also tap into databases through odbc. It was primarily written by Karl Dahlke.
>        '';
> -    license = licenses.gpl1Plus;
> +    license = lib.licenses.gpl1Plus;
>      homepage = http://edbrowse.org/;
> -    maintainers = [ maintainers.schmitthenner maintainers.vrthra ];
> -    platforms = platforms.linux;
> +    maintainers = let m = lib.maintainers; in [ m.schmitthenner m.vrthra ];

```suggestion
    maintainers = with lib.maintainers; [ schmitthenner vrthra ];
```
