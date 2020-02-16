From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 16 Feb 2020 00:24:12 +0000
Message-ID: <80075.rc379865426@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379865426
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A build tool to run Flutter applications on desktop";
> +    homepage = "https://github.com/go-flutter-desktop/hover";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.ericdallo ];
> +    platforms = platforms.unix ++ platforms.darwin;

if someone else wants to add darwin support, then can:
```suggestion
    platforms = platforms.linux;
```

```
Archive:  /nix/store/77xjx6rilnil2c9vh8rgbard1ry924mf-libflutter_engine.zip
  inflating: FlutterEmbedder.framework.zip
mv: cannot stat 'libflutter_engine.dylib': No such file or directory
```
