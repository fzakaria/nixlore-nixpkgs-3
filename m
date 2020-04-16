From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 3.8.0 -> 3.9.0
Date: Thu, 16 Apr 2020 03:02:38 +0000
Message-ID: <85216.c614388400@nixpkgs.nixlore.dev>
In-Reply-To: <85216@nixpkgs.nixlore.dev>
References: <85216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85216#issuecomment-614388400
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> 
> - nasc

Seems to truly break `nasc` and it's not broken on `master`. Output:

```
building
build flags: -j2 -l2 SHELL=/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash
Scanning dependencies of target qalculatenasc
[  5%] Building CXX object libqalculatenasc/CMakeFiles/qalculatenasc.dir/QalculateNasc.cc.o
/build/source/libqalculatenasc/QalculateNasc.cc: In function 'char* get_function_name(int)':
/build/source/libqalculatenasc/QalculateNasc.cc:38:13: error: 'string' was not declared in this scope; did you mean 'std::string'?
   38 |             string str = ename_r->name;
      |             ^~~~~~
      |             std::string
```

The problem seems to be a missing `using namespace std;`.

Perhaps the previous version of `libqalculate` brought that `using` in with an `#include` (that would be bad)?
