From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim is not compiled with clipboard support
Date: Tue, 20 Jun 2017 14:47:42 +0000
Message-ID: <26726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26726
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When getting Vim from the nixpkgs, it doesn't come with "clipboard support". This means copying & pasting from/to the X clipboard doesn't work.

### Steps to reproduce

Here's the relevant snippet from my `/etc/nixos/configuration.nix`:
```
  environment.systemPackages = with pkgs; [
    vim 
```
Here's how to ask `vim` whether clipboard support is enabled:
```
vim --version | grep clip
-clipboard       ..........
..........      -xterm_clipboard
```
The non-enabledness of the clipboard may also be observed by copying something elsewhere in the system and then in vim trying either `"+p` or `"*p` (paste from either of the 2 X11 registers)

## Technical details

* System: (NixOS: 17.03)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: ("17.03.1316.412b0a17aa")
* Sandboxing enabled: (false)

## Partial solution

I've taken a look at the Vim source to understand why this would be the case. The relevant snippets are in `src/configure.ac`

Detection of X11 headers:
```
  dnl Check if the X11 header files are correctly installed. On some systems
  dnl Xlib.h includes files that don't exist.  On some systems X11/Intrinsic.h
  dnl is missing.
  AC_MSG_CHECKING(if X11 header files can be found)
  cflags_save=$CFLAGS
  CFLAGS="$CFLAGS $X_CFLAGS"
  AC_TRY_COMPILE([#include <X11/Xlib.h>
#include <X11/Intrinsic.h>], ,
        AC_MSG_RESULT(yes),
        AC_MSG_RESULT(no); no_x=yes)
  CFLAGS=$cflags_save
```
X11 is a requirement for clipboard (`src/feature.h`):
```
#if defined(FEAT_NORMAL) \
        && (defined(UNIX) || defined(VMS)) \
        && defined(WANT_X11) && defined(HAVE_X11)
# define FEAT_XCLIPBOARD
# ifndef FEAT_CLIPBOARD
#  define FEAT_CLIPBOARD
# endif
#endif
```
The default vim package does not come with X11 as a build dependency, so it's understandable why clipboard support doesn't work.

Using this information, I have been able to locally compile a Vim with X11 (and hence clipboard) support (quoting from my `/etc/nixos/configuration.nix`):
```
  environment.systemPackages = [
    (pkgs.vim.overrideAttrs (oldAttrs: {
      buildInputs = (oldAttrs.buildInputs ++ [ pkgs.xorg.libX11 pkgs.xorg.libXt ]);
    }))
```
Obviously, this is not a full solution. In particular

1. It is a solution on the level of _my_ configuration rather than a pull request on nixpkgs
2. I've unconditionally depended on libX11's libraries. This is undesirable for the (many) scenario's in which X11 is in fact not available. I would assume it to be possible to express something along the lines of "if X11 is enabled, the following libraries are build dependencies". In any case, how this conditional translates into the Nix world I do not yet understand - (I picked up nix a few days ago)

Feel free to classify this issue report as you see fit (including closing it). The issue tracker simply seemed like the best location to me to document my findings.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26726
