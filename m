From: "xdevs23" <xdevs23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Tue, 17 Sep 2024 21:13:54 +0000
Message-ID: <49894.c2356947167@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-2356947167
X-GitHub-Login: xdevs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I already have a stdenv like

```
stdenv = pkgs.overrideCC llvm.stdenv (llvm.stdenv.cc.override { inherit (llvm) bintools; });
```

How do I combine this with ccache?
