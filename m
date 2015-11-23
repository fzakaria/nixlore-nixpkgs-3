From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do functors work?
Date: Mon, 23 Nov 2015 20:46:58 +0000
Message-ID: <11233.c159059451@nixpkgs.nixlore.dev>
In-Reply-To: <11233@nixpkgs.nixlore.dev>
References: <11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11233#issuecomment-159059451
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Can you test if NixOS/nix#717 does what you want? Note that the second argument of `__functor` has to be a `{}` style argument, but this works for me:
``` nix
with import <nixpkgs> {};

{ __functor = self: {}: runCommand "foo" {} ''
    echo foo > $out
  '';
}
```
