From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcftools: init at 1.3.1
Date: Fri, 24 Jun 2016 07:43:23 +0000
Message-ID: <16379.c228278626@nixpkgs.nixlore.dev>
In-Reply-To: <16379@nixpkgs.nixlore.dev>
References: <16379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16379#issuecomment-228278626
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is the best place for htslib?

Definitely `libraries`, since it's mainly intended as a library. Plenty of libraries ship a handful of /bin tools (`glibc` has 22).

> Only installing samtools or bftools linked to htslib but without a explicit htslib installation I can't use bgzip, tabix and htsfile commands. Did I do something wrong?

Not at all. This is how Nix works, and how it can work at all. :-)

On other distributions, installing a package immediately places all dependencies in your environment, e.g. installing something that depends on Qt might add `qtconfig` to your $PATH whether you want it or not. 97% of people don't.

In Nix & friends, a dependency can be installed _without_ being added to your environment (‘profile’ in Nix). In fact, most aren't. For example:

```
~$ ls /nix/store/*/bin/qtconfig
/nix/store/47279xy8rywgjp04gyjhwa9qrdm4v9v8-qt-4.8.7/bin/qtconfig
/nix/store/4j367a0vj5qpqb19f4d32h448qmwqf11-qt-4.8.7/bin/qtconfig
/nix/store/74fq35wjnfsb618zfqlp8wsh8ji955ay-qt-4.8.7/bin/qtconfig
# ... much more output ...
~$ qtconfig
bash: qtconfig: command not found
```

Even though qt4's `qtconfig` is in my /nix/store (about 20 times), it's not in my profile. I'd have to explicitly run `nix-env -iA qt4` to ‘see’ it.

Anyway: do `samtools` and/or `bftools` depend on any `htslib` _binaries_? If not, the current behaviour is probably what we want.
