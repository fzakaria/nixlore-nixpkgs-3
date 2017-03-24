From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is failing
Date: Fri, 24 Mar 2017 08:15:35 +0000
Message-ID: <24245.c288959495@nixpkgs.nixlore.dev>
In-Reply-To: <24245@nixpkgs.nixlore.dev>
References: <24245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24245#issuecomment-288959495
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco @3noch  Using `git bisect` I can confirm that the issue is related to:
```
→ git bisect bad 
24b47526ce38e3ccb073c776b32c0ea220f3c0f2 is the first bad commit
commit 24b47526ce38e3ccb073c776b32c0ea220f3c0f2
Author: Will Fancher <elvishjerricco@gmail.com>
Date:   Mon Mar 13 22:17:29 2017 -0400

    callCabal2nix: Don't rebuild unchanged cabal file
    
    It can be quite annoying that callCabal2nix will build a new derivation
    if anything in the source has changed, even if the cabal file hasn't.
```
