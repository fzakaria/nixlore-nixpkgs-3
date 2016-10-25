From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c++: added support of libcxx with clang
Date: Tue, 25 Oct 2016 10:58:12 +0000
Message-ID: <19832.c256003622@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832#issuecomment-256003622
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then, I tried this, into all-packages.nix:

```
  avro-cpp_libcxx = callPackage ../development/libraries/avro-c++ {                         
     stdenv = addAttrsToDerivation { NIX_CXXSTDLIB_COMPILE = "-nostdinc++";} libcxxStdenv;  
     boost = boost160.override {                                                            
       stdenv = addAttrsToDerivation { NIX_CXXSTDLIB_COMPILE = "-nostdinc++";} libcxxStdenv;
     };                                                                                     
  };                                                                                        
```

But boost compilation fails as clang in libcxxStdenv is unwrapped, and the NIX flags are not passed to the compiler, and boost compile process seems to ignore any CFLAGS or CXXFLAGS that can be passed...
Desperately searching a way to pass `-nostdinc++ -I{libcxx}/include/c++/v1` to clang++ for boost compilation
