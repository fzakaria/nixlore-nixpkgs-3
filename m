From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: nfd
Date: Wed, 28 Jan 2015 18:46:59 +0000
Message-ID: <4954.c71891294@nixpkgs.nixlore.dev>
In-Reply-To: <4954@nixpkgs.nixlore.dev>
References: <4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4954#issuecomment-71891294
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis said: 

```
[ 41/104] Compiling daemon/mgmt/internal-face.cpp

g++: internal compiler error: Killed (program cc1plus)
Please submit a full bug report,
with preprocessed source if appropriate.
```

I presume C++ ran out of memory.
Please could someone try this out on their localhost and merge if the build succeeds.

Please note line 19 of the patch:

```
 --sysconfdir=$out/etc \
```

I presume using $out/etc suffices?
