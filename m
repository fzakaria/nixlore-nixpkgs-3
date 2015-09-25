From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-packages: elpy init at 1.9.0 + deps (yasnippet, etc...)
Date: Fri, 25 Sep 2015 07:48:31 +0000
Message-ID: <10043.c143151491@nixpkgs.nixlore.dev>
In-Reply-To: <10043@nixpkgs.nixlore.dev>
References: <10043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10043#issuecomment-143151491
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acting on the suggestion, i've reworked the elpy derivation but hit yet again a new barrier.

``` nix
  elpy = melpaBuild rec {
    pname   = "elpy";
    version = "1.9.0";
    src = fetchFromGitHub {
      owner  = "jorgenschaefer";
      repo   = pname;
      rev    = "39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8";
      sha256 = "0q3av1qv4m6aj4bil608f688hjpr5px8zqnnrdqx784nz98rpjrs";
    };

    # EDIT: patch elpy.el and elpy-pkg.el for consistency, only elpy-pkg.el is needed for satisfying the build
    patchPhase = ''
      substituteInPlace elpy.el \
          --replace "company \"0.8.2\"" "company \"${company.version}\"" \
          --replace "find-file-in-project \"3.3\"" "find-file-in-project \"${find-file-in-project.version}\"" \
          --replace "highlight-indentation \"0.5.0\"" "highlight-indentation \"${highlight-indentation.version}\"" \
          --replace "pyvenv \"1.3\"" "pyvenv \"${pyvenv.version}\"" \
          --replace "yasnippet \"0.8.0\"" "yasnippet \"${yasnippet.version}\""
      substituteInPlace elpy-pkg.el \
          --replace "company \"0.8.2\"" "company \"${company.version}\"" \
          --replace "find-file-in-project \"3.3\"" "find-file-in-project \"${find-file-in-project.version}\"" \
          --replace "highlight-indentation \"0.5.0\"" "highlight-indentation \"${highlight-indentation.version}\"" \
          --replace "pyvenv \"1.3\"" "pyvenv \"${pyvenv.version}\"" \
          --replace "yasnippet \"0.8.0\"" "yasnippet \"${yasnippet.version}\""
    '';

     # EDIT2: overriding the package requiremens definition otherwise, it complains about 
     # company-0.8.12 not being accessible (which it is according to emacs-packages.nix...)
     packageRequires = [
       highlight-indentation company find-file-in-project pyvenv yasnippet
     ];

    meta = {
      description = "Emacs Python Development Environment";
      longDescription = ''
        Elpy is an Emacs package to bring powerful Python editing to Emacs.
        It combines a number of other packages, both written in Emacs Lisp as
        well as Python.
      '';
      license = gpl3Plus;
    };
  };

```

build output:

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:init-elpy+deps x [9:42:41]
$ nix-build -A emacs24PackagesNg.elpy
these derivations will be built:
/nix/store/lflzhzhmhp8wjdasirl6q2n4zrkcx0wz-emacs-elpy-1.9.0.drv
building path (s) ‘/nix/store/8hiyqp64ls8alnwrf9xvnvicawfpsr7i-emacs-elpy-1.9.0’
unpacking sources
unpacking source archive /nix/store/4d712m5ra20ky5j6dsgkdm0b37rdq8ml-elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src
source root is elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src
patching sources
configuring
no configure script, doing nothing
building

;;; elpy

Note: elpy :files spec is equivalent to the default.
/tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy-pkg.el -> /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy15347zrP/elpy-1.9.0/elpy-pkg.el
/tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy-refactor.el -> /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy15347zrP/elpy-1.9.0/elpy-refactor.el
/tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy.el -> /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy15347zrP/elpy-1.9.0/elpy.el
Wrote /tmp/nix-build-emacs-elpy-1.9.0.drv-0/elpy-39ea47c73f040ce8dcc1c2d2639ebc0eb57ab8c8-src/elpy-readme.txt
Built in 0.016s, finished at Fri Sep 25 07:42:43 2015
installing
Parsing tar file...
Parsing tar file...done
Package `highlight-indentation-0.7.0' is unavailable
builder for ‘/nix/store/lflzhzhmhp8wjdasirl6q2n4zrkcx0wz-emacs-elpy-1.9.0.drv’ failed with exit code 255
error: build of ‘/nix/store/lflzhzhmhp8wjdasirl6q2n4zrkcx0wz-emacs-elpy-1.9.0.drv’ failed
```

Somehow, the highlight-indentation required package to the right version, is not seen (EDIT3: which it is according to emacs-packages.nix as of this PR).

If I build highlight-indentation separately, it's ok though.

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:init-elpy+deps x [9:44:49]
$ nix-build -A emacs24PackagesNg.highlight-indentation
/nix/store/0pl51v3s7c0sdaki9j1ivwmv6xhqxm3r-emacs-Highlight-Indentation-for-Emacs-0.7.0

# tony at corellia in ~/repo/perso/nixpkgs on git:init-elpy+deps x [9:44:57]
$ grep Version result/share/emacs/site-lisp/highlight-indentation.el
;; Version: 0.7.0
```

Note: I use trivialBuild function for highlight-indentation derivation because melpaBuild rejects this package due to its repository name mismatching the mode name (a voluntary limitation in melpa's convention for the naming repository if I remember correctly). Could it be one reason?

What am I doing wrong or what did I possibly misunderstand?

Cheers,
