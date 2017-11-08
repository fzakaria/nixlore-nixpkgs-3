From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add manpage
Date: Wed, 08 Nov 2017 08:42:54 +0000
Message-ID: <31344.c342748907@nixpkgs.nixlore.dev>
In-Reply-To: <31344@nixpkgs.nixlore.dev>
References: <31344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-342748907
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't overrideManOutput always includes manpages ?
```
llvm = overrideManOutput llvm;
with
  # Add man output without introducing extra dependencies.
  overrideManOutput = drv:
    let drv-manpages = drv.override { enableManpages = true; }; in
    drv // { man = drv-manpages.man; /*outputs = drv.outputs ++ ["man"];*/ };
```

didn't know about lowPrio that's interesting
