From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Wed, 04 May 2016 07:54:17 +0000
Message-ID: <14967.c216770311@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-216770311
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @volhovM I saw this in my own haskell code. Here's a workaround:

```
ln -s $(gcc --print-file-name=libstdc++.so)
```

which creates a link in the current directory.
