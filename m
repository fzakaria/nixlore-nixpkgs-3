From: "mooori" <mooori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LIBCLANG_PATH environment variable from inside .nix expression
Date: Fri, 21 Jun 2024 16:48:21 +0000
Message-ID: <52447.c2183097207@nixpkgs.nixlore.dev>
In-Reply-To: <52447@nixpkgs.nixlore.dev>
References: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-2183097207
X-GitHub-Login: mooori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also hitting the issue of `stdarg.h` not being found and it seems like things are packaged differently now. On channel `24.05` I could resolve the issue by changing `llvmPackages.libclang` to `libclang.lib` in [the snippet posted above](https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-853429315).

```nix
{ ... }:
mkShell {
  nativeBuildInputs = [
      libclang.lib
      llvmPackages.libcxxClang
      clang
  ];
  LIBCLANG_PATH = "${libclang.lib}/lib";
  BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${llvmPackages.libcxxClang.lib}/lib/clang/${lib.getVersion clang}/include";
}
```
