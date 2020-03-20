From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 20 Mar 2020 23:33:28 +0000
Message-ID: <69130.c601953680@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-601953680
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried it, and I can bind to `C-s` and `C-q` in plain vim. Have you tried the configuration I posted above?

Thanks for the suggestions, I'm definitely learning different ways to approach this in Nix.  What you're suggesting is pretty neat, although I could not get it to work for me the same way.

First, I think we'd also want `let g:VM_Enabled = 1`, so I added that.

It does appear to work for `C-s` and `C-q` for me (maybe more recent versions of `vim` no longer need flow control overrides).

Still, it is not the same.  Here are the differences I see immediately:
- C-Z generates "^L:echo "Returning to Normal mode; press ^Z again to suspend Vimacs".  Unfortunately, it also adds this to the working buffer.  Maybe it's not functioning in command mode properly or not initializing the module properly?  Normally this is a message, not added to the buffer.  Some part is initialized incorrectly or in the wrong order.
- I lose my vim status bar, although perhaps this is due to nix hiding my original dotfiles.
- Other commands (`vm`, `vmdiff`, `vimacsdiff`) would also have to be added (the script handles all of these).  That's not complicated, but unclear if this path reduces complexity.
- `vim_configurable` has been broken on MacOS for years under Nix, so this fails to work for Mac

Thanks, Jason
