From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: How to specify fileSystems.X where X = an element of a list
Date: Tue, 19 Jul 2016 17:26:06 +0000
Message-ID: <17088.c233705601@nixpkgs.nixlore.dev>
In-Reply-To: <17088@nixpkgs.nixlore.dev>
References: <17088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17088#issuecomment-233705601
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about something like
```
let lib = (import <nixpkgs> {}).lib;
    mapFunction = fsname: "fsdefinition ${fsname}";
    generator = mapF: lib.fold (x: prev: prev // {fileSystems."${x}" = f x;}) {};
in 
  generator mapFunction [ "a" "b" ]
```
?

This doesn't work, because `(//)` operator doesn't merge recursively. Still have to figure out which of combinators merge recursively. (There is also https://github.com/NixOS/nix/issues/916 limitation of course)
