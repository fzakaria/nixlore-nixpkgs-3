From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkAliasOptionModule doesn't work if the newly created option doesn't have any definitions
Date: Thu, 15 Aug 2019 13:20:00 +0000
Message-ID: <63693.c521637857@nixpkgs.nixlore.dev>
In-Reply-To: <63693@nixpkgs.nixlore.dev>
References: <63693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63693#issuecomment-521637857
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp So we should replace this: https://github.com/NixOS/nixpkgs/blob/aa9d7eedf255724eab6a086a8a81dfd23a805c4b/lib/modules.nix#L721

With something like
```nix
{
  apply = x: throw "Option ${showOption from} has been renamed to
    ${showOption to}, which you should reference instead.";
}
```

?

So this would forbid the *use* of the original option (in addition to it already warning when the original option is defined). I think that would make sense, though it might have some annoying consequences for third-party modules (and our own too, because it might be hard to get rid of all original option usages).

So maybe something like this instead:
```nix
{
  apply = x: lib.warn "Option ${showOption from} has been renamed to
    ${showOption to}, which you should reference instead." (use (toOf config));
}
```

This then at least suggests that there might be some problems with the config (the potential non-bidirectional equality of renamed options).

Ping @rycee @Profpatsch
