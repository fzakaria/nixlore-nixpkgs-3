From: "jkryl" <jkryl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LIBCLANG_PATH environment variable from inside .nix expression
Date: Tue, 01 Jun 2021 12:20:18 +0000
Message-ID: <52447.c852079285@nixpkgs.nixlore.dev>
In-Reply-To: <52447@nixpkgs.nixlore.dev>
References: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-852079285
X-GitHub-Login: jkryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an update: with recent version of nixpkgs libclang has multiple outputs and lib output has to be used explicitly:
```diff
-    LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
+    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
```
