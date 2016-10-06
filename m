From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron fails to build on OSX because assertion fails in libcap/default.nix
Date: Thu, 06 Oct 2016 22:24:50 +0000
Message-ID: <19308.c252105818@nixpkgs.nixlore.dev>
In-Reply-To: <19308@nixpkgs.nixlore.dev>
References: <19308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19308#issuecomment-252105818
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to write a version for OS X myself.

There's already a couple of issues (https://github.com/NixOS/nixpkgs/issues/17073 and https://github.com/NixOS/nixpkgs/issues/6689) for building Electron from source, but apparently it's quite difficult—certainly beyond my Nix knowledge to fix.

Would it be possible to install Electron on OS X using a binary provided by Electron? I can fetch the Darwin binary as easily as the Linux one, but there are a few things I don't know:
- what do I need to do with the `Electron.app` file after I downloaded and extracted it?
- do I need some equivalent of `patchelf` to make external binaries work on OS X with Nix?
- what does `makeWrapper` do and would I need it for OS X as well?

I don't know if installing binaries like this is really practical on OS X or not, but if it is I could definitely work on updating the Electron derivation.
