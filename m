From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Sun, 09 Sep 2018 01:15:03 +0000
Message-ID: <38991.c419683525@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419683525
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it just about the closure size? Or are there other reasons to prefer system locales?

Currently on non-nixos systems, there's no good workaround. The options are:
  (a) overriding individual packages which are particularly broken, or
  (b) manually setting LOCALE_ARCHIVE_2_27 _somewhere_ in your system configuration

The second option is fragile - if you set it to the result of `pkgs.globcLocales`, that won't always be for version 2.27. It's also not obvious how to integrate this with nix (you can't reference the store path directly, you need to get the current path from `nix-build` or similar). I also don't even know of a good way to set this globally - if I set it in my shellrc, it won't take effect in applications launched from gnome, for example. If someone knows a general fix for non-nixos systems which isn't "upgrade glibc system wide", that would be appreciated.

But let's say I'm happy to pay whatever closure size is required. Would it be possible to implement a nixpkgs flag (in ~/.nixpkgs/config.nix) to do the wrapping in the glibc derivation or somewhere similar? Or is it still unknown how you'd actually implement that? Would it take out the option of binary caching, making me build everything myself?
