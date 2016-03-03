From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Thu, 03 Mar 2016 14:17:14 +0000
Message-ID: <12962.c191780597@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-191780597
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this error on NixOS running `master` at 1b1379a68d0abc60b61c751417dce516866247a3. Check this out:
```
$ emacs
bash: emacs: command not found

$ nix-shell -p "emacsWithPackages (p: [p.melpaPackages.magit])" --run "emacs -Q"
<emacs starts up>
```
Now run `M-x load-library RET magit RET` and `C-u M-x magit-status`. Choose a Git repository. Now hit `F` to start `magit-pull-popup`:
```
Actions
 <lambda> nil
 p magit-get-push-branch
 u magit-get-upstream-branch
 e elsewhere

Common Commands
 C-c C-c Set defaults       C-h i View popup manual    C-t Toggle this section
 C-x C-s Save defaults      ?     Popup help prefix    C-g Abort
```
Note the strange "lambda" in the menu. That doesn't look right? I don't have that error when installing magit through the normal MELPA interface; this happens only on Nix.

Cc: @ttuegel
