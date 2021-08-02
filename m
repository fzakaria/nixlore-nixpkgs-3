From: "freemagma" <freemagma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing with java applications does not work (cups)
Date: Mon, 02 Aug 2021 00:13:06 +0000
Message-ID: <17876.c890614685@nixpkgs.nixlore.dev>
In-Reply-To: <17876@nixpkgs.nixlore.dev>
References: <17876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17876#issuecomment-890614685
X-GitHub-Login: freemagma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the fact that #19167 was merged, I still get this same error for java applications. I am currently trying to build [crossfire](http://beekeeperlabs.com/crossfire/download-crossfire.html) like below, but when I try to print I get the same "No print service found" message. Even adding `--set LD_LIBRARY_PATH "{cups.out}/lib"` to the `makeWrapper` call does not work. Any ideas on how to fix this?

```nix
{ pkgs, ... }:
with pkgs;

stdenv.mkDerivation {
  name = "crossfire";

  src = fetchurl {
    url = "http://beekeeperlabs.com/download/CrossFire-1_3_1-linux.tgz";
    sha256 = "1yhhfa3zq8qxrpwllihfnh79lca8b1v6qyg9k1319qmqixm24i3m";
  };

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    mkdir -pv $out/share/java $out/bin
    cp -r * $out/share/java
    makeWrapper ${jre8}/bin/java $out/bin/crossfire \
      --add-flags "-jar $out/share/java/CrossFire.jar"
  '';

}
```
