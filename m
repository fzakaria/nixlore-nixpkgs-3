From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 16:09:51 +0000
Message-ID: <85542.c616171970@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-616171970
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, weird. It's a deterministic segfault, and I can reproduce the issue in nix-shell (master + this PR) by running the makefiles as-is:

```
unpackPhase
cd source
make -j 6
make -f minicargo.mk LIBS PARLEVEL=4
tools/bin/minicargo rustc-1.29.0-src/src/vendor/libssh2-sys/ --vendor-dir rustc-1.29.0-src/src/vendor --output-dir output/
```

https://gist.github.com/ProgVal/ab6b6bfa69a8accfb9ff34367b0a158f

But the same commands work fine outside nix-shell (Debian 10)
