From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix emacs-24.5 build on OS X
Date: Tue, 26 Jul 2016 16:09:54 +0000
Message-ID: <12864.c235318695@nixpkgs.nixlore.dev>
In-Reply-To: <12864@nixpkgs.nixlore.dev>
References: <12864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12864#issuecomment-235318695
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a few days ago I had `macport-24.5` from master fail with this exact same issue. It appears to be somewhat random as `macport-24.5` was building fine without it before that and I don't think that the base Emacs or the macport patches changed in the interim.

I understand that, in general, maintainers want to understand an issue before they apply a fix for it. However, in this case, I don't think that concern applies. If you Google the error message in the problem report, you'll see that it affects people all the time with Emacs on OS X; not just on Nix and not just with the macport patches, either. I don't know why it happens sometimes and others not. I don't think anyone from the Emacs team has ever gotten to the bottom of it, either, so I doubt any of us will -- the Emacs build process has its own strange and horrible way of creating an executable, a legacy from its Lisp heritage. 

There is even a precedent here for Nixpkgs: if you grep the Nixpkgs source tree, you'll see this link flag littered throughout as other OS X packages have had a similar issue. In fact, it's used by default for linking all Haskell-based shared executables on OS X.

It doesn't hurt to add the flag, in any case -- it doesn't affect code generation or other behavior. It adds maybe a few extra Kbytes in the executable header. 

So if I were you, I'd just apply the patch and be done with it. But I got tired of waiting for the Nixpkgs team to integrate this and am maintaining my own `nixpkgs` fork with this fix now, so you can do whatever you think is best.

p.s. When I submitted this patch, I thought that patching `emacs-24/default.nix` was sufficient, but in fact, you also need to apply it to `macport-24.5.nix`.
