From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Sun, 06 Mar 2016 20:37:18 +0000
Message-ID: <10874.c192983885@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-192983885
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recently been mulling this. We have all this `.nativeDrv` and `.crossDrv` and native vs normal dependencies, so that there is just one package set when cross compiling. But it might just be simpler to have separate build- and target- package sets, and just have them coincide in the non-cross-compiling case.
