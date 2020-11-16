From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 05:04:14 +0000
Message-ID: <64319.c727736127@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-727736127
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, in celebration of Cling 0.7 being released I took another stab at this. I studied how the Cling Packaging Tool script works and rewrote the derivation to work the same way. (I actually tried a version that used the script directly by pointing it at local clones of the source repos, but decided that was too complex.) Highlights of the new approach:

* Works with Cling 0.7
* No more patched LLVM needed, only a patched Clang
* Everything is built with Clang (no more confusion with having both GCC and Clang)
* By default `cling` is invoked with a set of flags to a) disable searching system include paths outside the Nix store and b) provide it with the necessary includes/library paths for a C (GNU libc) and C++ (LLVM 5) standard library. This can be turned off with a flag.
* Can also build a smaller "standalone" version, similar to what the packaging script produces, which can be used as a standalone executable but not as a library.

I'm hoping this one will be good to merge, could you guys take a look? CC @stephane-rolland
