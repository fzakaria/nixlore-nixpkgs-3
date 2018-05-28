From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 28 May 2018 17:35:34 +0000
Message-ID: <30670.c392575804@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-392575804
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-p` always uses stdenv it's roughly equivalent to an expression like this.

```nix
stdenv.mkDerivation {
  name = "shell-environment";
  buildInputs = [ llvmPackages.libcxxClang llvmPackages.libcxxStdenv ];
}
```

Since that doesn't use `libcxxStdenv.mkDerivation` it has the same problems as mentioned above.
