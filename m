From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix shell fails on borgbackup checkout - impure compile target?
Date: Mon, 26 Sep 2016 17:52:38 +0000
Message-ID: <18970.c249644946@nixpkgs.nixlore.dev>
In-Reply-To: <18970@nixpkgs.nixlore.dev>
References: <18970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18970#issuecomment-249644946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it compiled with the following change:
``` diff
{pkgs ? (import <nixpkgs> {})}:
pkgs.borgbackup.overrideDerivation (old: {
  src=./.;
  BORG_OPENSSL_PREFIX = pkgs.buildEnv {
    name="openssl_libs";
    paths = [ pkgs.openssl.dev pkgs.openssl.out];
  };
  BORG_LZ4_PREFIX = pkgs.lz4.out;
+  nativeBuildInputs = old.nativeBuildInputs ++ [pkgs.git];
})
```
My nixpkgs version is: b3d7eae0d686c4dc839056980451adbc51a6fad7
