From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 channel asks user to install unavailable and outdated version of oraclejdk8
Date: Tue, 29 Aug 2017 16:19:59 +0000
Message-ID: <28632.c325716905@nixpkgs.nixlore.dev>
In-Reply-To: <28632@nixpkgs.nixlore.dev>
References: <28632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28632#issuecomment-325716905
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does the following still try to download the 141 version?

```
    nixpkgs.config.packageOverrides = pkgs: {
      oraclejdk8 = pkgs.oraclejdk8.overrideAttrs (oldAttrs: {
	  productVersion = "8";
	  patchVersion = "144";
	  downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html;
	  sha256_i686 = "1i5pginc65xl5vxzwid21ykakmfkqn59v3g01vpr94v28w30jk32";
	  sha256_x86_64 = "1r5axvr8dg2qmr4zjanj73sk9x50m7p0w3vddz8c6ckgav7438z8";
	  sha256_armv7l = "10r3nyssx8piyjaspravwgj2bnq4537041pn0lz4fk5b3473kgfb";
	  jceName = "jce_policy-8.zip";
	  jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce8-download-2133166.html;
	  sha256JCE = "0n8b6b8qmwb14lllk2lk1q1ahd3za9fnjigz5xn65mpg48whl0pk";
	  });
      };
  };

environment.systemPackages = with pkgs; [ oraclejdk8 ];
```
