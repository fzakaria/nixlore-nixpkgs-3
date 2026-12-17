From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythia: fix the run path its plugins are found on
Date: Thu, 17 Dec 2026 15:26:37 +0000
Message-ID: <603815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603815
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217152637.XiMsmqeLfMrWe7biI74k_W8a_XfBNsPHgME65VqRiqY@z>

Pythia opens its plugins by file name alone: libpythia8lhapdf6.so, once a PDF set of LHAPDF is asked for ("PDF:pSet = LHAPDF6:..."). They are then looked up on the run path of libpythia8, which Pythia's Makefile sets to "../lib:$(PREFIX_LIB)".

On Linux, the fixup phase shrinks that to the directories of the libraries libpythia8 links. Its own directory is not one of them, so what was left was "../lib", relative to the working directory, and a program linked against Pythia stopped in its initialisation, unless LD_LIBRARY_PATH named Pythia's lib directory:

```
  PYTHIA Error in dlopen_plugin: libpythia8lhapdf6.so: cannot open
  shared object file: No such file or directory
  PYTHIA Error in BeamSetup::initPDFs: could not set up PDF for beam A
  PYTHIA Abort from BeamSetup::initBeams: PDF initialization failed
```

On Darwin, the two directories with the colon between them are one run path entry, of a directory that does not exist.

Make the run path the library's own directory: in the Makefile, and on ELF once more after the fixup.

Assisted-by: Claude Fable 5.2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603815
base-commit: 011bedd1dfe57d0fe0037e10b14da71b1f25e57f
