From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build by using internal gtest
Date: Wed, 26 Dec 2018 14:51:24 +0000
Message-ID: <52928.c449976802@nixpkgs.nixlore.dev>
In-Reply-To: <52928@nixpkgs.nixlore.dev>
References: <52928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52928#issuecomment-449976802
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, even if I remove the split outputs, `result/lib/cmake/GTest/GTestTargets.cmake` will still be broken:

```
set_target_properties(GTest::gtest PROPERTIES
  INTERFACE_COMPILE_DEFINITIONS "GTEST_LINKED_AS_SHARED_LIBRARY=1"
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}//nix/store/cg7qb5dch7gd6rgpxz2c00xvqwxb4lwc-gtest-1.8.1/include"
  INTERFACE_SYSTEM_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}//nix/store/cg7qb5dch7gd6rgpxz2c00xvqwxb4lwc-gtest-1.8.1/include"
)
```

I have just recently fixed the same issue in [openjpeg](https://github.com/NixOS/nixpkgs/pull/52715/commits/3148c89b3cae9f508001b80e674f3578474480cc) but they do not use generated export files like gtest [does](https://github.com/google/googletest/pull/1338).
