From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Fri, 08 Apr 2016 11:19:15 +0000
Message-ID: <10026.c207384934@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-207384934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### No working mirror anymore

Now the situation got much worse. The upstream package archive was recently overwritten by the final state of TeX Live 2015, so there is nowhere to download from, except for the packages that are in our binary cache (mainly the closure of `texlive.combined.scheme-small`). People will be getting broken hashes.

I suppose we would best import it all into our binary cache. Upstream just mirrors the daily-changing state and expects distros to solve anything else on their own. Even the unpacked packages are fixed-output derivations (by sha1); I found locally all packages required for running but not those with documentation or sources.

@edolstra: is it acceptable to mirror these at least? They're not too big:

```
$ nix-push --dest ~/texlive-cache/ (nix-build -Q -E 'with import ./. {}; lib.filter (p: p.tlType == "run") texlive.scheme-full.pkgs')
[...]
total compressed size 589.87 MiB, 34.4%
```

It's likely other users have the other types of packages as well. We all know the fixed hashes, so trust shouldn't be an issue in this step...

Any other ideas?
