From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Thu, 14 Jun 2018 16:10:59 +0000
Message-ID: <26561.c397350884@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-397350884
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 The problem is that people perceive `override` as being unable to add overrides without nuking previous overrides. If you use *only* overrides, you can use the old attrset to maintain old overrides:

```nix
haskellPackages.override (old: {
  overrides = lib.composeExtensions (old.overrides or (_: _: {})) (self: super: {
    # ...
  });
})
```

If you use `extend`, then you immediately lose the ability to use `override` for inputs like `ghc` or `all-cabal-hashes`. `extend` is *fundamentally* worse, but *ergonomically* much better. Thus I propose that we fix `extend`. Until then, you unfortunately have to know what kind of package set you're receiving to know which you should use; if you're receiving one that has been `extend`'d, then you *must* use `extend`. Otherwise you're free to use either, though you *should* use `override`, as it will continue to allow future `override`s on other inputs and still allow `extend` to come after.

TL;DR: `overrides` is technically better, but only if you know the quirk about preserving old overrides, and it's not always actually possible.
