From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Fri, 03 Nov 2017 01:45:55 +0000
Message-ID: <31075.c341605681@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341605681
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I installed this package Guix is asking me to install Guile-git:
```bash
guix pull: error: Guile-Git is missing but it is now required by 'guix pull'.
Install it by running:

  guix package -i guile-git
  export GUILE_LOAD_PATH=$HOME/.guix-profile/share/guile/site/2.2:$GUILE_LOAD_PATH
  export GUILE_LOAD_COMPILED_PATH=$HOME/.guix-profile/lib/guile/2.2/site-ccache:$GUILE_LOAD_COMPILE
D_PATH
```
The problem is when I do this I get this error whenever I run guix pull:
```bash
Updating from Git repository at 'https://git.savannah.gnu.org/git/guix.git'...
Backtrace:
           5 (primitive-load "/usr/bin/guix")
In guix/ui.scm:
  1384:12  4 (run-guix-command _ . _)
In ice-9/boot-9.scm:
    837:9  3 (catch _ _ #<procedure 7f8048f66ac0 at guix/ui.scm:460…> …)
    837:9  2 (catch _ _ #<procedure 7f8048f66ad8 at guix/ui.scm:548…> …)
In guix/scripts/pull.scm:
    230:2  1 (report-git-error #<<git-error> code: -1 message: "curl…>)
In unknown file:
           0 (_ #<<git-error> code: -1 message: "curl error: Could n…>)

ERROR: ERROR: Wrong type to apply: #<syntax-transformer git-error?>
```
I haven't done anything with Guix except install this package...
