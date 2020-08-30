From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Sun, 30 Aug 2020 16:30:11 +0000
Message-ID: <36947.c683441146@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-683441146
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems to be (partially?) solved in #91293 by @Ericson2314.
I have found two unresolved subissues:
1. webkitgtk is still [built with clangStdenv](https://github.com/NixOS/nixpkgs/blob/5f40ba47d55230719a91574eb67d3fac24f52bbf/pkgs/top-level/all-packages.nix#L15680) even though now it does not fail to build with gcc stdenv.
2. glibc preInstall that was [removed](https://github.com/NixOS/nixpkgs/pull/36948/files#diff-3df9312aa20a5fd8b586ab7c1027fc62) and then [restored](https://github.com/NixOS/nixpkgs/commit/319ebef3a361a914fc2e3b90bc9ff66ed8d2e107#diff-3df9312aa20a5fd8b586ab7c1027fc62) is still present. May it be removed again?
