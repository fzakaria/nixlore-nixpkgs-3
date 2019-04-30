From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Tue, 30 Apr 2019 11:31:19 +0000
Message-ID: <59718.rc279713664@nixpkgs.nixlore.dev>
In-Reply-To: <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.patch.c4d895e304c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279713664
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "bluej-bin-${version}";
> +  src = fetchurl {
> +    url = "https://www.bluej.org/download/files/BlueJ-linux-${version}.deb";
> +    sha512 = "c9c5c905d6dcf4388fe1423179be836ad8d35a4d197e53706a5764d9192c439aa60b80a28b87222b9f16ed1534d7a7768d924fc06ddd95107aea3cb00570c22a";
> +  };
> +
> +  buildCommand = ''

I had a chance to play with this a little bit and this might not be prefect but something like this would be preferable:

```
  dontBuild = true;
  propagatedBuildInputs = [ jetbrains.jdk ];
  nativeBuildInputs = [ makeWrapper ];

  unpackPhase = ''
    ar xf $src
    tar xf data.tar.xz
  '';

  installPhase = ''
    mkdir -p $out
    cp -r usr/* $out/

    makeWrapper ${jetbrains.jdk}/bin/java $out/bin/bluej \
      --add-flags "-Djavafx.embed.singleThread=true -Dawt.useSystemAAFontSettings=on -Xmx512M -cp \"$out/share/bluej/bluej.jar:${jetbrains.jdk}/lib/tools.jar\" bluej.Boot"
  '';
```
