From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 25 Oct 2019 12:40:05 +0000
Message-ID: <69130.c546337265@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-546337265
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add `andrep/vimacs` to `vim-plugin-names`. This is what causes it to appear in `generated.nix`.

Done - added this, rebased against master, and broke out maintainer addition to a separate commit.

> Why add `set nopaste` and `inoremap <C-c> <C-l>`? (What is it about nix/nixpkgs that requires this here instead of either upstream on in users' configs?)
>

The documentation generally suggests it is on the user to add such modifications to their vimrc file, although as you might expect this requires the end-user to not just use the application but also make corresponding modifications to their environment.  The documentation around this is, at best, confusing.  In my experience, I've found this undesirable for novice users expecting "emacs-like" behavior.

One of the great features of Nix is the ability to use RTP to optionally include the module, so you can now use vimacs in both ways -- if someone adds the vimPlugin and uses a standard vim plugin loader, they have access to using the module in a vim-mode and can change their vimrc as desired for any configuration (or partial configuration) of their choosing.  If they use the script, they get the emacs-style options turned on without vimrc changes affecting their base vim runs.

> I was able to build and use this on NixOS.
>
> Thanks!

Really appreciate you taking a look!

Thanks, Jason
