From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Sun, 25 Sep 2016 01:35:55 +0000
Message-ID: <14404.c249397300@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-249397300
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding a libtool dependency to fix the osx build error, but it wasn't as simple as that (see my closed PR above).  Next error is

```
Scanning dependencies of target shaderc_combined_genfile
[ 92%] Generating libshaderc_combined.a
Usage: /nix/store/c5fzlwrfva8alj03b4r1haf670pi2mxy-libtool-2.4.6/bin/libtool [OPTION]... [MODE-ARG]...
Try 'libtool --help' for more information.
libtool:   error: unrecognised option: '-static'
```

I don't have access to an osx machine, and fixing it via travis is tedious.  Does anyone want to try to fix it?  Should we just disable it on osx?  It's at least theoretically useful with something like MoltenVK.
