From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 28 Jun 2016 11:33:45 +0000
Message-ID: <16391.c229023854@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-229023854
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks, my project started compiling... and xindy is broken again!

```
% xindy -V
xindy release: 2.5.1
xindy script version: 1.18
xindy: Could not execute xindy kernel: No such file or directory
```

I think the TeX Live maintainers changed the way xindy is packaged, they don't compile it at all. So, instead of patching `xindy-?.?.?/user-commands/xindy.in` for system's clisp, could you please patch directly `xindy.pl`? I think this will solve it.

Could you also let me know how I could get into the installation environment so that I can help you more directly, with some patches? I mean a command like `nix-shell`, but for texlive-new packages.

Many thanks again for your efforts so far!
