From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: init at 2.59c
Date: Thu, 23 Apr 2020 20:25:16 +0000
Message-ID: <76645.c618647527@nixpkgs.nixlore.dev>
In-Reply-To: <76645@nixpkgs.nixlore.dev>
References: <76645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76645#issuecomment-618647527
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh - that's exactly the issue which my "copy, don't link" change was supposed to fix. What's happening is the nix cc wrapper isn't detecting that it should run in c++ mode and so isn't including the cpp stdlib (I never experienced the crash you mentioned in https://github.com/AFLplusplus/AFLplusplus/issues/316). I _have_ found that c++ projects are harder to build with afl than c ones, especially ones that use a mix of c/c++. What method of setting the compiler were you using when you tried this?

An example of how I successfully afl-compiled a nix c++ package was adding the lines

```
   AFL_INST_RATIO="10";
   AFL_HARDEN="1";
   AFL_LLVM_LAF_SPLIT_SWITCHES="1";
   AFL_LLVM_LAF_TRANSFORM_COMPARES="1";
   AFL_LLVM_LAF_SPLIT_COMPARES="1";
   preConfigure = ''
     export CC=${aflplusplus}/bin/afl-clang-fast CXX=${aflplusplus}/bin/afl-clang-fast++
   '';
```

to the `qpdf` package. Worked a treat for me. Does it work for you?
