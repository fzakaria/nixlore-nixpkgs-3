From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Remove redundant hardening
Date: Thu, 31 Aug 2017 23:53:54 +0000
Message-ID: <28555.c326450408@nixpkgs.nixlore.dev>
In-Reply-To: <28555@nixpkgs.nixlore.dev>
References: <28555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28555#issuecomment-326450408
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a bug in Nix?
```
$ nix-repl
Welcome to Nix version 1.11.13. Type :? for help.

nix-repl> :a import <nixpkgs> { }
Added 7763 variables.

nix-repl> lib.subtractLists ["a" "b"] ([ "a" "b" ])
[ ]

nix-repl> lib.subtractLists ["a" "b"] ([ "a" ] ++ (lib.optional true ["b"]))
[ [ ... ] ]

nix-repl> builtins.length (lib.subtractLists ["a" "b"] ([ "a" ] ++ (lib.optional true ["b"])))
1

nix-repl> builtins.head (lib.subtractLists ["a" "b"] ([ "a" ] ++ (lib.optional true ["b"])))
[ "b" ]
```
