From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: libgccjit (for trying gccemacs)
Date: Sun, 08 Dec 2019 20:06:08 +0000
Message-ID: <75288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75288
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
`libgccjit` lives in the `gcc` src package and is an optional `configure` flag to build, just like the other backends:
https://gcc.gnu.org/onlinedocs/gcc-8.3.0/jit/internals/index.html

There was a previous attempt at allowing an option for this here:
https://github.com/NixOS/nixpkgs/pull/13400

Motivation: In the emacs world, recently there's been a lot of interest in trying to improve performance of elisp, including adding some threading support, adding `libjansson` for C JSON serialization/deserialization, etc.  One such project in this camp is `gccemacs`, which adds native compilation to elisp files with `libgccjit`:
http://akrl.sdf.org/gccemacs.html
https://lists.gnu.org/archive/html/emacs-devel/2019-11/msg01137.html

It's possible the author may succeed in getting it into emacs master, in which case we'll need to add `libgccgit` support regardless, but in the meantime packaging it would allow us to easily support a `gccemacs` build in one of the NUR emacs overlays.  

**Metadata**
All metadata is shared with `gcc`, since it's in the same src repo with the same license.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75288
