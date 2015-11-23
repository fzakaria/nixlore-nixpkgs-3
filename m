From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do functors work?
Date: Mon, 23 Nov 2015 20:00:58 +0000
Message-ID: <11233.c159047114@nixpkgs.nixlore.dev>
In-Reply-To: <11233@nixpkgs.nixlore.dev>
References: <11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11233#issuecomment-159047114
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure what you're trying to do here. Note that `__functor` should take two arguments, and this "works" for some definition of works:
``` nix
with import <nixpkgs> {};


{ __functor = self: arg: runCommand "foo" {} ''
    echo foo > $out
  '';
} {}
```
