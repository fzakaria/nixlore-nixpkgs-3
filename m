From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sat, 09 Mar 2019 21:02:41 +0000
Message-ID: <57123.c471221710@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471221710
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### haskellPackageOverrides

Yep, I guess, if @peti won't answer in the next couple of days I'll just comment it out.

> ### functionTo

I saw that, I'm :+1: on your proposal there but I think `packageOverrides` has exactly the type I gave it here and that can't be expressed as `*Selector`, AFAICS.

> ### _file -> file
>
> ...
> At least I know file name.

By pasting your example into a random config I get

> Module `configuration.nix:anon-1' has an unsupported attribute `_file'. This is caused by assignments to the top-level attributes `config' or `options'.

which is the expected correct behavior. You don't have a filename in your example because you `evalModules` on a nix expression, try to supply a path instead, e.g.

nix-repl> evalModules { modules = [ ../simple-2-modules.nix ]; }

> ### make unifyModuleSyntax idempotent 
>
> I don't understand the comment. Which previous patch?

_file -> file (duh)

> ### pushDownProperties

I don't believe it can make a difference in this case because the function is small and the value is immediately GC'd, but I'll check.

> ### opaque type

> This looks like introspection thing. It would generate questions - "what is this?". I guess a "module system manual" is needed now.

I added some explanations both to the comment above it and to the nixos manual, though.

> I'm also not a фанат of introducing concepts without usages - maybe combine into one commit with next one?

The commit that uses it is too big, IMHO.

> ### move defaults

What, you don't have

```
[alias]
    praise = blame -w -M -C
```

in your `~/.gitconfig`, such blasphemy!

> ### the last commit
> looks very strange, have yet to review it.

Yep, it touches a bunch of stuff, unfortunately I didn't come up with a way to break it into pieces.
