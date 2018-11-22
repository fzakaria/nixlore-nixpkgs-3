From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Thu, 22 Nov 2018 14:18:42 +0000
Message-ID: <38231.c441044038@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-441044038
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks,

I've been working on trying to build this package in a more reliable way and have so far come up with the following:

**default.nix**
```
self: super:

{
  yarn2nix = super.callPackage ( builtins.fetchTarball { 
    url = "https://github.com/moretea/yarn2nix/archive/8a6b9dcf7cef8840eb7bc64d7639bad566af2e9d.tar.gz";
    sha256 = "0ih11vcd9ad5y13877bxz7ijsykhqwdfwmvwhic3xlgcdhxji80v";
  }) {};

  oni = self.yarn2nix.mkYarnPackage rec {
    name = "oni";
    version = "v0.3.7-beta3";

    src = super.fetchFromGitHub {
      owner = "onivim";
      repo = "oni";
      rev = version;
      sha256 = "0kd8m17war8wsm7v8qwkdx2756y43lmj4i0xv7g2m40hl7idihd1";
    };

    patches = [
      ./browser_tsconfig.patch
      ./yarn.patch
    ];

    nativeBuildInputs = with super; [ pkgconfig python xorg.libxkbfile xorg.libX11 ];

    # The following is needed because yarn dependencies are fetched before patching runs.
    # With that in mind - we need to force patch the yarn lock file before the fetch occurs.
    yarnLock = super.runCommand "yarn.lock" {} ''
      cp ${src}/yarn.lock .
      patch -p1 -o - < ${./yarn.patch} > $out
    '';


    # When this command runs - a LOT of node processes are started and soak up all
    # available memory. This doesn't happen when the same command is run manually.
    buildPhase = ''
      ${super.yarn}/bin/yarn run build
    '';

    # We never reach this section so the issue isn't here...
    postInstall = ''
      rm $out/bin/oni

      cat <<EOF > $out/bin/oni
      #!${super.bash}/bin/bash
      PATH=${super.stdenv.lib.makeBinPath [ super.electron super.python super.nodejs super.neovim ] }
      electron "$out/libexec/${name}/deps/${name}/lib/main/src/main.js"
      EOF

      chmod +x $out/bin/oni
    '';
  };
}
```
**yarn.patch**
```
--- a/yarn.lock
+++ b/yarn.lock
@@ -2305,7 +2301,7 @@
 
 classnames@^2.2.3, classnames@^2.2.5:
   version "2.2.5"
-  resolved "https://codeload.github.com/JedWatson/classnames/tar.gz/34a05a53d31d35879ec7088949ae5a1b2224043a"
+  resolved "https://codeload.github.com/JedWatson/classnames/tar.gz/34a05a53d31d35879ec7088949ae5a1b2224043a#dc5d48c08eeffc4406102736457dac2273d6e389"
 
 clean-css@4.1.x:
   version "4.1.11"
```
**browser_tsconfig.patch**
```
--- a/browser/tsconfig.json
+++ b/browser/tsconfig.json
@@ -9,9 +9,7 @@
         "module": "esnext",
         "moduleResolution": "node",
         "newLine": "LF",
-        "noEmitOnError": true,
         "noFallthroughCasesInSwitch": true,
-        "noImplicitAny": true,
         "noImplicitReturns": true,
         "noImplicitThis": true,
         "noUnusedLocals": true,
```
The problem I'm facing is very odd though - I'm getting the dependencies fetched properly, getting the build to start but I end up with a LOT of node processes running during the build and I'm running out of RAM (I have 8GB RAM + 6GB swap - should be enough.)

I notice if I build outside of nix (just using the nix-shell to install dependencies, then build using yarn) it works just fine so very strange. The only difference I see is that I'm pulling dependencies live from the Internet when not using Nix but other than that - seems the same. I even apply the same patch files to the sources to enable it to build and it works.

Any ideas folks? I see the solution above but it seems very complicated and involving various packages which shouldn't be needed (and aren't when compiling manually) so it seems to me that the code above should work just fine.
