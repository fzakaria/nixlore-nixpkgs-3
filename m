From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 11 Apr 2016 13:35:27 +0000
Message-ID: <10851.c208346234@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-208346234
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reviewed the patch. I _think_ I understand the high-level design and implications, but I clearly didn't dig into fixed-point magic since my mind doesn't handle that abstraction (if anyone wants to draw that logic out, many of us will be happy). I'll trust test to prove it works.

Here's my general overview (from user perspective - I hope @nbp can confirm I'm not mistaken):
- given two nixpkgs checkouts A and B, take packages A as a base
- build all packages that changed in B - but skip all dependencies.
- using similar logic as in `pkgs.replaceDependencies`, replace dependencies in B using A hashes

So we'd ship two channels, A being `stable` and B being `stable-security`. 

So far I have only one nitpick, these changes share some of the functions in `pkgs/build-support/replace-dependency.nix`
