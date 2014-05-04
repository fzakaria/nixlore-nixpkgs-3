From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sun, 04 May 2014 11:24:33 +0000
Message-ID: <2488.c42130635@nixpkgs.nixlore.dev>
In-Reply-To: <2488@nixpkgs.nixlore.dev>
References: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488#issuecomment-42130635
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5849a91e8dfba9fa1d4bd10b75aa65e2ce2296da changed the default builder to set 

```
configureFlags+=" --ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.ghc.name}/${self.pname}-${self.version}";
```

on Linux. I guess, we'll need something similar for Darwin, too. The problem seems to be, though, that Darwin's ld doesn't accept `-rpath` the way Linux does. What would be the proper way to configure a run-time search path at link-time on Darwin?
