From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sun, 10 Jan 2016 16:17:02 +0000
Message-ID: <12203.c170364129@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-170364129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's have a look at current master 7dba3bafba, x86_64-linux only. The large sets I can see as reported by `nix-env -qa` (simplified; package counts in thousands):

```
11.7  haskellPackages
 8.8  rPackages
 4.0  ^python and ^pypy
 3.0  ^emacs
 1.0  ^perl
 0.6  ^go1[45]
 0.4  ^linux
 0.5  ^kde5
 0.3  ^kde4
 0.3  ^gnome3
```

The above amounts for ~60k packages of trunk-combined (due to it having two platforms). Note that Haskell+R make together more than a half of all jobs in trunk-combined.

I can think of splitting these large sets into separate jobsets and only keeping a few important ones in the default sets, but that would also have some disadvantages, e.g. one couldn't easily see build-status changes around some time for _all_ of the packages Hydra builds.
