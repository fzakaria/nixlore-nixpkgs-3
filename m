From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Tue, 25 Oct 2016 15:22:21 +0000
Message-ID: <19859.c256067283@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256067283
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy : thank you! With that patch, I'ts now easy to reproduce the problem with boost:

Build ok:

```
boost160libcxx37 = callPackage ../development/libraries/boost/1.60.nix {
    stdenv = llvmPackages_37.libcxxStdenv;
};
```

Build NOT ok:

```
boost160libcxx38 = callPackage ../development/libraries/boost/1.60.nix {
    stdenv = llvmPackages_38.libcxxStdenv;
};
```

Same errors as here: [boost160libcxx.out.txt](https://github.com/NixOS/nixpkgs/files/550613/boost160libcxx.out.txt)
