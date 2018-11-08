From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use ccache with clang on Linux
Date: Thu, 08 Nov 2018 06:06:31 +0000
Message-ID: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that due to this line, the `ccache` expression only creates wrappings for gcc on Linux:

```
      unwrappedCC = stdenv.cc.cc;
```

https://github.com/NixOS/nixpkgs-channels/blob/unstable/pkgs/development/tools/misc/ccache/default.nix#L31

What I expected to work, but does not at all, is the following:

```
    stdenv = hiPrio (overrideCC (hiPrio llvmPackages_7.stdenv) ccacheWrapper);
```

Not only does this not make a wrapped `clang` and `clang++` available, but even the `cc` still refers to the normal wrapped `gcc`. If I `ls $NIX_CC/bin` I see the `ccache` wrappers, but they all point to `gcc` as well, I believe due to the above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49894
