From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs config: apply module system
Date: Tue, 28 Jun 2016 15:46:13 +0000
Message-ID: <16531.c229091279@nixpkgs.nixlore.dev>
In-Reply-To: <16531@nixpkgs.nixlore.dev>
References: <16531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16531#issuecomment-229091279
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo I think what @edolstra meant was something simpler, just a chunk of text that can be associated with the function in the AST such as `builtins.getDoc :: lambda -> string`. With the right precedence it might even just be a new builtin function too:

``` nix
let myFunction = doc
  ''
    This documents my function
  ''
  (a: b: a + b);
```
