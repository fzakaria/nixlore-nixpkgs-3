From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Cannot use xmonad-contrib on NixOS.
Date: Sat, 12 Jan 2019 19:38:49 +0000
Message-ID: <22381.c453775363@nixpkgs.nixlore.dev>
In-Reply-To: <22381@nixpkgs.nixlore.dev>
References: <22381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22381#issuecomment-453775363
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm that this happens if you had installed xmonad-with-packages via command line (nix-env or nox utlities). Also, when (by mistake) i invoked xmonad from command line after doing a succesfull recompilation via mod-q, i got the folowing error message:

```
XMonad is recompiling and replacing itself another XMonad process because the current process is called "xmonad" but the compiled configuration should be called "xmonad-x86_64-linux"
XMonad will use ghc to recompile, because "/home/flavio/.xmonad/build" does not exist.
XMonad skipping recompile because it is not forced (e.g. via --recompile), and neither xmonad.hs nor any *.hs / *.lhs / *.hsc files in lib/ have been changed.
X Error of failed request:  BadAccess (attempt to access private resource denied)
  Major opcode of failed request:  2 (X_ChangeWindowAttributes)
  Serial number of failed request:  7
  Current serial number in output stream:  8

```
Don't think the error is especially useful, except the part that says that a _build_ folder was not found. 

Anyway,  I saw in the past people complaining of strange behavior if you get the same package installed globally (via environment.system.packages) and at user space, so this is maybe a bit more deep than only with xmonad...
