From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc5 -> release
Date: Fri, 08 May 2020 12:05:01 +0000
Message-ID: <83350.c625783330@nixpkgs.nixlore.dev>
In-Reply-To: <83350@nixpkgs.nixlore.dev>
References: <83350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83350#issuecomment-625783330
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this should work in a derivation recipe: `printf 'script\nexit\n' | lldb > $out`.

and strangely, the following derivation builds just fine in my `nix-repl`;
``` nix
stdenv.mkDerivation {
  name = "lldb-scriptable";
  buildInputs = [ coreutils lldb_10 ];
  installPhase = "export PATH=$coreutils/bin; printf 'script\nexit\n' | ${lldb_10}/bin/lldb > $out";
  phases = [ "installPhase" ];
}
```
