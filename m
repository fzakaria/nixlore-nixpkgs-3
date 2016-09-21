From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 12:20:35 +0000
Message-ID: <18803.c248594850@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248594850
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch there are different ways to look at this:
I'll list pros and cons of `mkEnableOption` (keep in mind that code is read more often than it's written (hopefully)):

#### Reading code

:heavy_plus_sign:  read 1 instead of 4 lines
:heavy_minus_sign:  have to know the definition of `mkEnableOption` (if you don't know it, find the definition and look it up only to see its "pretty self-descriptiveness")

#### Writing code

:heavy_plus_sign:  write 1 instead of 4 lines **if** all default values are acceptable
:heavy_plus_sign:  cannot forget **(optional)** attributes `default`, `type` and `example` (All other options you create should have them as well, so why would you forget them only for the `enable` option!?)
:heavy_minus_sign:  defaults may not be suitable:
- use `mkEnableOption` but override (e.g. `mkEnableOption "abc" // { description = "blabla"; }`
- use `mkOption` instead

:heavy_minus_sign:  have to know about `mkEnableOption` and remember to use it 
- otherwise there's extra work for the reviewer and the original author
- or we introduce more inconsistency into our codebase

```
~/nixpkgs ag mkEnableOp nixos/modules | wc -l                                                                   
182
~/nixpkgs ag enable -A4 nixos/modules | ag  'type.*bool' | wc -l                                                        
397
```
