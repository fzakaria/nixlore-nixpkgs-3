From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide builder or tool for Electron
Date: Tue, 09 Jun 2020 12:47:39 +0000
Message-ID: <46382.c641268562@nixpkgs.nixlore.dev>
In-Reply-To: <46382@nixpkgs.nixlore.dev>
References: <46382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46382#issuecomment-641268562
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is that the npm module pulls in a binary during installation, which expects libraries and ELF loader where there aren't any, and force-building it so it gets the correct ones would take a very long time.

Electron is far from the only npm module with this problem. I wonder if we can create a wrapper that detects updated node modules at startup, and scans them for binaries that aren't using the Nix ELF loader, and patches them to use the correct loader and libraries.

For binary packages in nixpkgs there's an automatic patchelf script that does this, but no idea how to call it from outside a builder.

As for detecting updated modules, how about touching each module directory to be 1970 and then doing a quick scan on node startup for changed directories? That should catch freshly installed modules.
