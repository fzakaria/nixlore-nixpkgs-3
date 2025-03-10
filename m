From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LIBCLANG_PATH environment variable from inside .nix expression
Date: Mon, 10 Mar 2025 22:49:58 +0000
Message-ID: <52447.c2712020466@nixpkgs.nixlore.dev>
In-Reply-To: <52447@nixpkgs.nixlore.dev>
References: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-2712020466
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what worked for me:

```nix
nativeBuildInputs = with pkgs; [
  llvmPackages.libclang
  llvmPackages.libcxxClang
  clang
];

LIBCLANG_PATH = with pkgs; "${llvmPackages.libclang.lib}/lib";
BINDGEN_EXTRA_CLANG_ARGS =
  with pkgs;
  "-isystem ${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major (lib.getVersion clang)}/include";
```
