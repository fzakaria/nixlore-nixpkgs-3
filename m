From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Tue, 30 Aug 2016 19:35:03 +0000
Message-ID: <17902.c243553646@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-243553646
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm on 10.9.5. My commits used to work when based on master from a week ago. Based on yesterdays master I had this strange problem with the lazy symbol binding. Today I get

```
Undefined symbols for architecture x86_64:
  "_voucher_mach_msg_set", referenced from:
      _configopen in configUser.o
      _configlist in configUser.o
      _configadd in configUser.o
      _configget in configUser.o
      _configset in configUser.o
      _configremove in configUser.o
      _configadd_s in configUser.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
builder for ‘/nix/store/l0g6ar3m6f0s6yc8kgiy07977c2gjiyi-configd-osx-10.8.5.drv’ failed with exit code 1
```

on trying to build my [fix-python3.5-jupyter-1.0.0 branch](https://github.com/knedlsepp/nixpkgs/tree/fix-python3.5-jupyter-1.0.0).
