From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C++ binary compiled with -m32 doesn't run outside build environment
Date: Tue, 01 Oct 2019 22:51:53 +0000
Message-ID: <70179.c537264613@nixpkgs.nixlore.dev>
In-Reply-To: <70179@nixpkgs.nixlore.dev>
References: <70179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70179#issuecomment-537264613
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving a note if someone stumbles over this and tries to create a 32 bit C++ binary:

`pkgsi686Linux.stdenv` doesn't even add 64 bit library directories to the rpath, thus when using this instead of `stdenvMulti` the issue with patchelf is circumvented
