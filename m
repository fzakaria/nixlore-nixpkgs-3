From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sun, 24 Sep 2017 04:59:28 +0000
Message-ID: <29675.c331687301@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331687301
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow okay. :question: :question:

How about remove `oraclejdk8distro` from `nixpkgs.config.packageOverrides` entirely and just putting it under `environment.systemPackages`?

So possibly something like:

``` nix
{
  environment.systemPackages = with pkgs;
    [ 
      (oraclejdk8distro true true).overrideAttrs (oldAttrs: {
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
      })
    ];
 }
```
