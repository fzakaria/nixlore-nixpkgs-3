From: "HittingSmoke" <HittingSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Directories created from fetchFromGitHub are not writable
Date: Tue, 29 Mar 2016 02:06:44 +0000
Message-ID: <14277.c202667811@nixpkgs.nixlore.dev>
In-Reply-To: <14277@nixpkgs.nixlore.dev>
References: <14277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14277#issuecomment-202667811
X-GitHub-Login: HittingSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar is there a reason for that from a design context? In the manual the option `dontMakeSourcesWritable` says it is set to 0 by default to not cause problems. It seems like forcing anything fetched from GitHub or any other URL outside of the context of `src` as read only would just cause problems, especially with no way to override it requiring an ugly workaround.

For now I've just copied the ngx_pagespeed source to another directory and got it compiling fine. It really just feels like an ugly and pointless hack though. If I understand derivations properly, creating a new one just to copy one folder into another sounds like adding a ton of unnecessary code for a problem that I've solved with a two-line hack consisting of creating a new folder and copying the contents of an already downloaded GitHub repo to it.

My working test expression really now only has two extra lines:

```
preConfigure = ''
  mkdir psolshim
  cp -r ${nps-ext}/* psolshim/
  tar -xzvf ${psol} -C psolshim
'';
```

At best this feels like it should be considered a bug. At worst a big design flaw. Maybe I'm missing something because of how new I am to Nix expressions, but it seems like a major violation of DRY in any context.
