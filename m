From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Mon, 07 May 2018 20:56:27 +0000
Message-ID: <40039.c387203801@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387203801
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I guess we will need to put it in shellHook too for it to work with ```stack```.

The problem with the env hook is that gpgme shouldn't have to know Stack exists at all. It might make more sense to just replace NIX_LDFLAGS & NIX_CFLAGS_COMPILE directly to emulate cc-wrapper behavior (which stack should be calling anyway right?)

Has anyone looked into rewriting all headers to give absolute path names for ```include``` calls? That would solve most of these ```propagated``` build cases I think & Nix would treat them like it does dynamic libraries. Probably a huge change but could be worth doing & avoids some of the propagated cases where it really just needs the header file (not all though).
