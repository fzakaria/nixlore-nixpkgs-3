From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell sparkle package fails to build with Gradle error
Date: Wed, 30 Nov 2016 02:14:24 +0000
Message-ID: <20802.c263762588@nixpkgs.nixlore.dev>
In-Reply-To: <20802@nixpkgs.nixlore.dev>
References: <20802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20802#issuecomment-263762588
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's trying to use $HOME and failing, because $HOME under a nix-build user is `/var/empty`. You need to set $GRADLE_USER_HOME for the Gradle command:

```nix
overrideCabal sparkle (drv: {
  libraryToolDepends = [
    (stdenv.mkDerivation {
      name = "gradle-wrapped";
      buildInputs = [ pkgs.makeWrapper ];
      phases = [ "installPhase" ];
      installPhase = "makeWrapper ${gradle}/bin/gradle $out/bin/gradle --set GRADLE_USER_HOME /tmp";
    })
  ];
})
```
