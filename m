From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix fails
Date: Thu, 03 Oct 2019 08:26:16 +0000
Message-ID: <70250.c537843166@nixpkgs.nixlore.dev>
In-Reply-To: <70250@nixpkgs.nixlore.dev>
References: <70250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70250#issuecomment-537843166
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now everything works

```
        accelerate-llvm = super.haskell.lib.dontCheck (
          hself.callCabal2nixWithOptions "accelerate-llvm" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-llvm";
            rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
          }) "--subpath accelerate-llvm" { }
        );
        accelerate-llvm-ptx = super.haskell.lib.dontCheck (
          hself.callCabal2nixWithOptions "accelerate-llvm-ptx" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-llvm";
            rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
          }) "--subpath accelerate-llvm-ptx" { }
        );
        accelerate-llvm-native = super.haskell.lib.dontCheck (
          hself.callCabal2nixWithOptions "accelerate-llvm-native" (builtins.fetchGit {
            url = "https://github.com/AccelerateHS/accelerate-llvm";
            rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
          }) "--subpath accelerate-llvm-native" { }
        );
 ```
