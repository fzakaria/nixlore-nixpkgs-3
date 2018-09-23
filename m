From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to download the oraclejdk package
Date: Sun, 23 Sep 2018 16:22:00 +0000
Message-ID: <47223.c423828405@nixpkgs.nixlore.dev>
In-Reply-To: <47223@nixpkgs.nixlore.dev>
References: <47223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47223#issuecomment-423828405
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with the OracleJDK is that you need to accept their licenses **before** the actual download which is implemented with `requireFile` in `nixpkgs`.

Most packages render instructions how to install the unfree tarball into the Nix store, obviously the `oraclejdk` doesn't (as I unfortunately have to use it as well for work, I'll file a patch tonight to fix this).

I did the following:

* download the proper JDK (`jdk-8u181-linux-x64.tar.gz` in my case) from https://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html (IIRC you don't need an Oracle account for this)
* run `nix-prefetch-url file:///path/to/the/tarball
* allow unfree packages in your config (as @srhb explained)
* install `pkgs.oraclejdk` in your `configuration.nix` or `nix-env -iA`
