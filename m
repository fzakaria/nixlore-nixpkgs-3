From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texlive-{core,extra}: remove docs and sources
Date: Tue, 28 Jul 2015 16:51:28 +0000
Message-ID: <9029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation of packages and sources to build stuff don't seem to be needed in typical use cases, and they took quite some space, going from:

```
1.6G    /nix/store/jj5inbfzzvm8sz278vk6izlqxym718i0-texlive-core-2014
2.0G    /nix/store/b2b67jphwkhnmcl7vsqpczsnh9zcbr7p-texlive-extra-2014
3.5G    total
```

to:

```
926M    /nix/store/fg3sq8py57za1l5gqcyds9zi8as3yy5l-texlive-core-2014
818M    /nix/store/cy067520l5b5bl2v1yfwfmwkbr5kzh52-texlive-extra-2014
1.8G    total
```

I tested building asymptote, eprover, and some LaTeX and LyX stuff of mine.

Maintainers @7c6f434c, @jwiegley, @lovek323; perhaps also @peti is interested. If you have any good test cases, it would be good to try them.

After this reduction, it might be conceivable to build the `texLive` attribute on Hydra. /cc @edolstra, see 7f54f9965 discussion. (For the other unpack-only texLive packages it's still useless.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9029
base-commit: c2de55e6f85071052e965c309cb5dd694bbed59d
