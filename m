From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Thu, 05 May 2016 05:53:39 +0000
Message-ID: <14967.c217081367@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-217081367
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volhovM: I would expect that's because of line

```
--set-rpath ${stdenv.lib.makeLibraryPath deps}:$(cat $NIX_CC/nix-support/orig-cc)/${libDir} \
```

as libstdc++ is no longer on that RPATH after splitting gcc, but if you say it's fixed now...
