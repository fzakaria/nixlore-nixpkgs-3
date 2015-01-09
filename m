From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename gcc-wrapper to cc-wrapper and make compatible with clang
Date: Fri, 09 Jan 2015 19:36:34 +0000
Message-ID: <5676.c69386577@nixpkgs.nixlore.dev>
In-Reply-To: <5676@nixpkgs.nixlore.dev>
References: <5676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5676#issuecomment-69386577
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this totally breaks the 

```
assert stdenv.cc ? gcc;
```

assertions in glibc and glib. What would be the best way to fix them, perhaps expose the `ccName` and write

```
assert stdenv.cc.ccName == "gcc";
```

?
