From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c++: added support of libcxx with clang
Date: Tue, 25 Oct 2016 07:48:03 +0000
Message-ID: <19832.c255962043@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832#issuecomment-255962043
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, but I couldn't change the clang version and always got clang 3.7. But I need to use clang 3.8.
My call is:

```
avro-cpp` = avro-cpp.override {
      llvmPackages = llvmPackages_38;
      boost = boost160clang38;
      libcxxSupport = true;
 };
```

If I use `stdenv = clangStdenv;`, I still get clang 3.7, even if I put `clang=clang_38`
Is there a better way?
