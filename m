From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update: neovim
Date: Fri, 29 May 2015 11:13:56 +0000
Message-ID: <7956.c106777006@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956#issuecomment-106777006
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer:

I'd started a similar patch mere hours before, which I admittedly spent my sweet time testing and merging. The forking silliness also ~~pi~~threw me off. Rename your forks, people...

Relevant differences:
- The package is now named `neovim-${date}`, as it should be. Versions should start with a number or Nix won't treat them as such. No "latest" or "nightly", I'm afraid.
- It only bundles neovim's `libvterm`, but uses `libmsgpack` and `unibilium` from nixpkgs. I also got the `<glib.h>` error. No idea how I solved it.

If you have the cycles to spare, you can update to af15a20 and try it out. Let me know what breaks; I've been too gentle to it so far.

> Unfortunately, I cannot build due to a build error (which shouldn't occour, I guess). Can you reproduce?

For future reference: the build fails because the attribute `licenses.lgpl-3` that you used in `unibilium` doesn't exist. It's either `lgpl3` or `lgpl3Plus`.
