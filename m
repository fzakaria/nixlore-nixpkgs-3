From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 25 Oct 2019 19:15:03 +0000
Message-ID: <69130.c546478332@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-546478332
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which documentation suggests adding these two specific things?  I don't see them in http://algorithm.com.au/code/vimacs/about/ or in https://github.com/andrep/vimacs .

I appreciate that this is trying to be helpful, but I'm wary of making vimacs work differently in Nix than elsewhere, and just the _difference_ creating another little pain point when someone is trying to migrate a bunch of their things to Nix at the same time.

Best thing: If these really should just be defaults, let's propose them upstream (such as like this: https://github.com/chkno/vimacs/pull/1/files ).  Having links to documentation where this is recommended and being able to say in the pull request "Why say 'should' in documentation instead of just doing it?" would create the right kind of conversation, I think.

Second best thing: 1. Explain in a comment in `pkgs/applications/editors/vim/vimacs.nix` why this should be done (doc links), why it can't go upstream, and why it's painful to push it off to the user, and 2. Make it easy to turn it off, such as by having `buildCommand` pull in this part from another field that can be overridden:
```
  extraArgs = ''-c "set nopaste" -c "inoremap <C-c> <C-l>"'';
  buildCommand = ''
    ...
    '--cmd "let g:VM_Enabled = 1" --cmd "set rtp^=@rtp@" ${extraArgs}' \
    ...
```
and then if someone doesn't want this, they can
```
self: super: {
  vimacs = super.vimacs.overrideAttrs(_: { extraArgs = ""; });
}
```
