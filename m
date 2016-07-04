From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Mon, 04 Jul 2016 08:31:19 +0000
Message-ID: <16391.c230234903@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-230234903
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`texlive-20160523-source.tar.xz` is no longer available, so `bin.nix` has to be modified:

```
   common = rec {
     src = fetchurl {
-      url = "ftp://tug.org/historic/systems/texlive/${year}/texlive-${year}0523-source.tar.xz";
-      sha512 = "9fdd69d237238385240e918456f54791a38e57b573edf5df839c57e56a00090"
-        + "12b68b7b92298c3e137181325e2be84d7a84e9c7cf41ae9739bb3329d84194564";
+      url = "ftp://tug.org/historic/systems/texlive/${year}/texlive-${year}0523b-source.tar.xz";
+      sha512 = "915fa2f5e2099dd385ef81033db7aafdf09558c0c200fed0748a8a42fd61f69"
+        + "d3eaac9decea334e30981af739dd81061a9b1d6853c7f6d00285fe0be40e26c3e";
     };
```
