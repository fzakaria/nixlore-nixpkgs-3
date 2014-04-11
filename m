From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Fri, 11 Apr 2014 15:45:34 +0000
Message-ID: <1000.c40218320@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-40218320
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is not fixed:

```
Hermes:/usr/local/src/nixpkgs master $ nix-env -iA nixpkgs.aspell nixpkgs.aspellDicts.en
replacing old `aspell-0.60.6.1'
replacing old `aspell-dict-en-7.1-0'
installing `aspell-0.60.6.1'
installing `aspell-dict-en-7.1-0'
building path(s) `/nix/store/1g1bz5zxr9rpg79cmnkra724wb933ziv-user-environment'
created 1140 symlinks in user environment
Hermes:/usr/local/src/nixpkgs master $ aspell dicts
Hermes:/usr/local/src/nixpkgs master $ 
```

Doing some analysis reveals that the aspell install creates the following directory:

```
/Users/johnw/.nix-profile/lib/aspell-0.60
```

But nixpkgs.aspellDicts.en installs into this directory:

```
/Users/johnw/.nix-profile/lib/aspell
```

Using `strace` (well, `dtruss` on the Mac), I can verify that `aspell` is only look for dictionaries in the first directory, and so it doesn't find it.
