From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lesstif: port motif to darwin and switch texlive to motif
Date: Sat, 30 Jul 2016 10:49:25 +0000
Message-ID: <17359.c236358731@nixpkgs.nixlore.dev>
In-Reply-To: <17359@nixpkgs.nixlore.dev>
References: <17359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17359#issuecomment-236358731
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently compiling this on my 10.9 machine and it seems to compile fine with only minimal changes.
-  Removing the weak aliasing `XM_ALIAS`, which is not supported on darwin
- Including the correct header for `malloc` in the demo program `demos/programs/workspace/xrmLib.c`

Especially I didn't have to [remove `lib/Xm/Xm.h`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/motif/default.nix#L32) or patch the `bindings` file to make it work.

My changes are located here: https://github.com/knedlsepp/nixpkgs/commit/d148388679275f499338aa8e4dca3ec6d1159a76

I have only tested a few of the demos and they seem to work correctly.
**Edit:**
Catclock seems to work.
