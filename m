From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Mon, 23 Sep 2019 22:08:08 +0000
Message-ID: <69318.c534304414@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534304414
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, man (I am a dude Lebowski),

look:

Going into any derivation:
```shell
> nix-shell {/home/pyro/src/nix/pkgs} -A bash

$ nix repl
````

Now REPL:
```nix
nix-repl> lib = import <nixpkgs/lib>
               SET = with lib; {
               EDITOR = [ "VAL" ];
               } // {
               EDITOR = lib.mkIf false [ "TRUE" ];
               }


# :p <expr>     Evaluate and print expression recursively

# Evaluating, printing result:

nix-repl> :p SET           
{ EDITOR = { _type = "if"; condition = false; content = [ "TRUE" ]; }; }

nix-repl> :p SET.EDITOR
{ _type = "if"; condition = false; content = [ "TRUE" ]; }

```
`mkIf false` should result in the `else` case, isn't it? So if you are right, the `EDITOR` must have `[ VAL ]`, is't it?

As I see it, there is no mentioning `[ "VAL" ]` in recursive evaluation of expression.
