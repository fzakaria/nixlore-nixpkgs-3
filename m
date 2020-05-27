From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Wed, 27 May 2020 22:21:28 +0000
Message-ID: <88950.rc431475932@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r431475932
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -4,146 +4,165 @@
> [...]
>        install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
> -        "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour5.png"
> +        "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour6.png"
>      done
>      install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
>    '';
>  
> +  NIX_LDFLAGS = "-lpthread";

```suggestion
  LINKFLAGS = "-lpthread";
```
see rationale #79303
