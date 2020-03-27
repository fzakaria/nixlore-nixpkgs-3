From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Fri, 27 Mar 2020 12:04:35 +0000
Message-ID: <83119.c604963556@nixpkgs.nixlore.dev>
In-Reply-To: <83119@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-604963556
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I've found the issue(s).

- `old = throw ...` will actually assign the `throw` to the literal `old`, i.e. `old` is not an expression. To get the behaviour you intended there it would have to be `"${old}" = throw ...`.
- `lib.mapAttrs` creates a new attribute set keyed by the old keys by default, so we don't need to explicitly create an attribute set in the first place.

The current implementation results in an attribute set like this

```
nix-repl> deprecations
{ gist-vim = { ... }; vim-jade = { ... }; vundle = { ... }; youcompleteme = { ... }; }

nix-repl> deprecations.gist-vim
{ old = «error: gist-vim was renamed to vim-gist. Please update to vim-gist.»; }
```

I guess the vim packages implementation evaluates all attributes of the plugins for some reason, which is why the `throw` works there. The `vim-plug` implementation never evaluates `gist-vim.old`. `gist-vim` is just an attrset, and it doesn't have the `rtp` attribute.

So in summary, to fix it you need to replace `deprecations` with

```nix
  deprecations = lib.mapAttrs (
    old: new: throw "${old} was renamed to ${new}. Please update to ${new}."
  )(
    builtins.fromJSON (builtins.readFile ./deprecated.json)
  )
```
