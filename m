From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Fri, 25 Sep 2015 12:40:56 +0000
Message-ID: <10043.c143208703@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143208703
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Will do better next time

I should have left a blank field when opening this PR
and ask for help in a comment...
Sorry for the noise.

# Original comment to not lose history...
``````
Hello,

It's WIP because i hit some issue with emacs package dependencies version.

I don't see how to fix it.
If someone could help me by pointing me to the right direction, it'd be great :D (thanks in advance).

# problem description

I'm trying to add the emacs package elpy but i hit dependencies mismatch issue.

The dependencies are ok by themselves (from a nix-build stand point for the moment, no runtime check yet).
I declared the missing dependencies and used the latest available as of today (on github).

For elpy though, the dependencies needed are lesser versions.

So, when trying to build elpy, i've got a `Package '<deps>' is unavailable`
(for example with <deps> as `highlight-indentation-0.5.0`, indeed, only 0.9.0 is declared)

Here is a detailed message with the error:
``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:init-elpy+deps x [20:12:07]
$ nix-build -A emacs24PackagesNg.elpy
these derivations will be built:
/nix/store/ssw6npwqgjm58pdcjw5c8x5kc0h65nnf-emacs-elpy-1.9.0.drv
building path (s) ‘/nix/store/w9g9x38hf0szzmppfdv7awax7jz0w6h1-emacs-elpy-1.9.0’
unpacking sources
unpacking source archive /nix/store/4d712m5ra20ky5j6dsgkdm0b37rdq8ml-elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src
source root is elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src
patching sources
configuring
no configure script, doing nothing
building

       ;;; elpy

Note: elpy :files spec is equivalent to the default.
/tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy-pkg.el -> /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy2088751D/elpy-1.9.0/elpy-pkg.el
/tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy-refactor.el -> /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy2088751D/elpy-1.9.0/elpy-refactor.el
/tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy.el -> /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy2088751D/elpy-1.9.0/elpy.el
Wrote /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy-readme.txt
Built in 0.016s, finished at Thu Sep 24 18:14:17 2015
installing
Parsing tar file...
Parsing tar file...done
Package `highlight-indentation-0.5.0' is unavailable
builder for ‘/nix/store/ssw6npwqgjm58pdcjw5c8x5kc0h65nnf-emacs-elpy-1.9.0.drv’ failed with exit code 255
error: build of ‘/nix/store/ssw6npwqgjm58pdcjw5c8x5kc0h65nnf-emacs-elpy-1.9.0.drv’ failed
```
`highlight-indentation` is a new package (as of this PR), so I could install the 0.5.0 and not the latest.

Still, `company`, which is also a dependency, already exists in nixpkgs with a superior version than the dependencies needed by elpy.
(0.8.2 is the dependency version needed but 0.8.12 is the one in nixpkgs).

Is it possible to either:
- override the dependencies version to ask for a lesser one?
- bypass the number version declared in emacs package (less clean i suppose)

If not, what's the solution, go and make a pr on elpy's package to increase its deps version?

Thanks for any help

Cheers,
``````
