From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: nix-build from carnix is not creating binary
Date: Tue, 27 Feb 2018 10:28:51 +0000
Message-ID: <35593.c368823394@nixpkgs.nixlore.dev>
In-Reply-To: <35593@nixpkgs.nixlore.dev>
References: <35593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35593#issuecomment-368823394
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me, just need some more deps:
```
$ carnix -o hello.nix --src ./. Cargo.lock --standalone
(using generated hello.nix, not default.nix from repo!)
$ nix-build hello.nix -A novault_0_4_0
...
= note: /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lX11          
             /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/ld: cannot find -lXtst
             collect2: error: ld returned 1 exit status
```

Your problem seems to be due to wrong `--src` argument (your `default.nix` has `--src  ./src` )
