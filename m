From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 13 Aug 2020 19:43:14 +0000
Message-ID: <29661.c673674284@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-673674284
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little step that makes llvm compiles ok:

When I remove the two steps in the unpackPhase taking care of the tools directory of root.clang and root.cling:

    unpackPhase = ''
        runHook preUnpack
        cp -r "$llvmSrc/." .
        chmod u+w ./tools
        # mkdir -p ./tools/cling && cp -r "$clingSrc/." ./tools/cling
        # mkdir -p ./tools/clang && cp -r "$clangSrc/." ./tools/clang
        chmod -R u+w .
        runHook postUnpack
        '';

then **root.llvm compiles nicely** without the error messages complaining about `std::vector<llvm::StringRef>`, using nixos compiler nixpkgs.clang_9.

I will re-add the steps one by one to see when the issue start to happen. And check different compilers also.
