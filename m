From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Sat, 08 Apr 2017 02:59:10 +0000
Message-ID: <24692.c292690266@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-292690266
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I found that Haskell executables built with lld in nix that also link `-l` system shared libraries don't link correctly, with entries in `ldd` in resulting executbles being `not found` (rpaths are missing). That's because `ld` and `gold` have wrappers that do the following:

https://github.com/NixOS/nixpkgs/blob/593b46fd1dcbbd0e963e9aee13d738ae6bdb3d08/pkgs/build-support/cc-wrapper/ld-wrapper.sh#L133

```
 # First, find all -L... switches.

    # Second, for each directory in the library search path (-L...),
    # see if it contains a dynamic library used by a -l... flag.  If
    # so, add the directory to the rpath.
```

`lld` currently doesn't have such a wrapper.
