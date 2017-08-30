From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 channel asks user to install unavailable and outdated version of oraclejdk8
Date: Wed, 30 Aug 2017 01:15:02 +0000
Message-ID: <28632.c325849172@nixpkgs.nixlore.dev>
In-Reply-To: <28632@nixpkgs.nixlore.dev>
References: <28632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28632#issuecomment-325849172
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkocha2 So I believe @vcunat is talking about [this](https://github.com/NixOS/nixpkgs/blob/5543e992f1d66aa4fb4e7ec19597bbe8b8ac18a8/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix#L79) `mkDerivation` call. So if you look at the top of the file you can see these attributes being passed in, and you'll have to see how `mkDerivation` uses these passed in variables to override the correct attributes properly. For example I think you can override the `name` and `src` attributes like so:

``` nix
{
  nixpkgs.config.packageOverrides = pkgs: {
    oraclejdk8 = let
      abortArch = abort "jdk requires i686-linux, x86_64-linux, or armv7l-linux";
      productVersion = "8";
      patchVersion = "144";
      downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html;
      sha256_i686 = "1i5pginc65xl5vxzwid21ykakmfkqn59v3g01vpr94v28w30jk32";
      sha256_x86_64 = "1r5axvr8dg2qmr4zjanj73sk9x50m7p0w3vddz8c6ckgav7438z8";
      sha256_armv7l = "10r3nyssx8piyjaspravwgj2bnq4537041pn0lz4fk5b3473kgfb";
      jceName = "jce_policy-8.zip";
      jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce8-download-2133166.html;
      sha256JCE = "0n8b6b8qmwb14lllk2lk1q1ahd3za9fnjigz5xn65mpg48whl0pk";
    in pkgs.oraclejdk8.overrideAttrs (oldAttrs: {
      name = "oraclejdk-${productVersion}u${patchVersion}";
      src =
        if stdenv.system == "i686-linux" then
          requireFile {
            name = "jdk-${productVersion}u${patchVersion}-linux-i586.tar.gz";
            url = downloadUrl;
            sha256 = sha256_i686;
          }
        else if stdenv.system == "x86_64-linux" then
          requireFile {
            name = "jdk-${productVersion}u${patchVersion}-linux-x64.tar.gz";
            url = downloadUrl;
            sha256 = sha256_x86_64;
          }
        else if stdenv.system == "armv7l-linux" then
          requireFile {
            name = "jdk-${productVersion}u${patchVersion}-linux-arm32-vfp-hflt.tar.gz";
            url = downloadUrl;
            sha256 = sha256_armv7l;
          }
        else
          abortArch;
    });
  };
}
```

(And remember you can access the `mkDerivation` attributes from that file with `oldAttrs`.) I haven't tested this though! 😕 But I hope this helps somewhat.
