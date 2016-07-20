From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: How to specify fileSystems.X where X = an element of a list
Date: Wed, 20 Jul 2016 07:24:39 +0000
Message-ID: <17088.c233864091@nixpkgs.nixlore.dev>
In-Reply-To: <17088@nixpkgs.nixlore.dev>
References: <17088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17088#issuecomment-233864091
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB so, you want something like this:

```
#/etc/nixos/configuration.nix
{pkgs, config, ...}:
let generatedFSs =...;
in {
  various configurations ...;
}
// generatedFSs
```

with `(//)` as recursively merging combinator, right?
