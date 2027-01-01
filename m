From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.types.addCheck is broken
Date: Fri, 01 Jan 2027 16:21:14 +0000
Message-ID: <396021.c8285424497@nixpkgs.nixlore.dev>
In-Reply-To: <396021@nixpkgs.nixlore.dev>
References: <396021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396021#issuecomment-8285424497
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same loss occurs for more types than `addCheck str`. Two identical declarations are sufficient:
```nix
let
  lib = import <nixpkgs/lib>;
  port = lib.mkOption { type = lib.types.port; };
  eval = modules: (lib.evalModules { modules = modules ++ [ { config.x = 99999; } ]; }).config.x;
in
{
  once = builtins.tryEval (eval [ { options.x = port; } ]);
  twice = builtins.tryEval (eval [ { options.x = port; } { options.x = port; } ]);
}
```
`once` fails, because 99999 is not a valid port. `twice` gives 99999, because the merged type is plain `int`.

When I merge a type with itself, these types lose their check:

- `types.port`, `ints.between`, `ints.u8` and the other range-limited types in `ints` and `numbers`
- `nonEmptyListOf`, which then accepts `[ ]`
- `passwdEntry`, which then accepts `:`
- `pkgs`
- `shellPackage`, which overrides `check` directly and does not use `addCheck`

The cause is the same for all of them: the type replaces `check`, but keeps the `typeMerge` and `functor` of its base type.

I propose this rule as a minimum: **if you merge a type with itself, the result is that type.** This rule is independent of the result for two different types.

### Union or intersection

For two different declarations, the module system is not consistent now:

| Declarations | Merged type | Direction |
| --- | --- | --- |
| no type and `str` | `str` | intersection |
| `enum [ "a" ]` and `enum [ "b" ]` | `enum [ "a" "b" ]` | union |
| `port` and `int` | `int` | union, but only because the check is lost |
| `port` and `ints.u8` | `int` | neither: it accepts values that both types reject |
| `strMatching "a"` and `str` | error | none |

`lib` cannot reliably compare two check functions. Thus, a general fix in `addCheck` must combine the checks, and it must select a direction. I made a prototype of each:

- [Intersection](https://github.com/KiaraGrouwstra/nixpkgs/commit/a1076f15bc76ba5615984b9429eef7cf866b0bbc): the merged type accepts a value only if both declarations accept it. `port` and `int` give the range of `port`.
- [Union](https://github.com/KiaraGrouwstra/nixpkgs/commit/fdd189490eee06c13bfe0b3ebc1284ce99e7ef66): the merged type accepts a value if one of the declarations accepts it. `port` and `int` give `int`, as they do now.

With both prototypes, a type made with `addCheck` keeps its check when it merges with itself, and the order of the declarations has no effect in the cases that I tested. `lib/tests/modules.sh` and `lib/tests/misc.nix` pass. The prototypes have these limits:

- They do not correct `shellPackage`.
- The merged type keeps the description of the base type.

With both prototypes, a configuration that has an invalid value and evaluates now can start to fail. Union has the smaller effect: it rejects only values that all declarations reject.

Which direction do you prefer?

---

AI disclosure: I used Claude Code (Claude Opus 5.6) for the investigation, the prototypes and the text of this comment.
