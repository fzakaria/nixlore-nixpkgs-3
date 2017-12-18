From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmst: 2017.03.18 -> 2017.09.19
Date: Mon, 18 Dec 2017 02:58:28 +0000
Message-ID: <32789.rc157393540@nixpkgs.nixlore.dev>
In-Reply-To: <32789.patch.5fa03bf73768@nixpkgs.nixlore.dev>
References: <32789@nixpkgs.nixlore.dev> <32789.patch.5fa03bf73768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32789#discussion_r157393540
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cmst/default.nix b/pkgs/tools/networking/cmst/default.nix
> @@ -1,41 +1,33 @@
> [...]
> -      --replace "/usr/share" "$out/share"
> -  '';
> -
> -  postInstall = ''
> -    wrapProgram $out/bin/cmst \
> -      --prefix "QTCOMPOSE" ":" "${libX11}/share/X11/locale"
> +  postPatch = ''
> +    for f in cmst.pri \

You might want to just patch all files:

```
  postPatch = ''
    for f in $(find . -name \*.cpp -o -name \*.pri -o -name \*.pro); do
      substituteInPlace $f --replace /etc $out/etc --replace /usr $out
    done
  '';
```
