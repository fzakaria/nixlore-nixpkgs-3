From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Mon, 22 Jan 2018 10:57:12 +0000
Message-ID: <31263.c359389840@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-359389840
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reply to https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359367384

> Dynamically wrapping certain executables is very error-prone, impossible in some cases (e.g. executables are checksummed) and also duplicates effort for every app that would need to run such executables.
The problem is that people simply copy broken `LD_LIBRARY_PATH` examples from Stack Overflow.

I'm sure 99.9% of the apps don't checksum their start scripts and make the same error of

```
LD_LIBRARY_PATH=...
```

instead of

```
LD_LIBRARY_PATH='...${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
```

which can be fixed with a `sed` script. The 0.01% which can't be fixed automagically should be reported to developers.

Also, while I don't like `NIX_SSL_CERT_FILE` and think we should just make something better (a list!), I think there's a difference between it and `NIX_LD_LIBRARY_PATH`.

* `SSL_CERT_FILE` is not a list. How, as a developer, do I add my stuff there except by overriding it? Do I need maintain cert db and update it with the contents of `SSL_CERT_FILE` just for my piece of software? That's crazy.

* `LD_LIBRARY_PATH` is a list, if I, as a developer, override it instead of adding my stuff to the front of it - its my fuckup.
  Adding `NIX_*` version just makes the problem worse by adding another place to fuck it up.
