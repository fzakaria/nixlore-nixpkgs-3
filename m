From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposed plan to package the dotNET ecosystem in Nix [Discussion]
Date: Fri, 22 May 2015 15:42:54 +0000
Message-ID: <7938.c104694718@nixpkgs.nixlore.dev>
In-Reply-To: <7938@nixpkgs.nixlore.dev>
References: <7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7938#issuecomment-104694718
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up that I have started cleaning up mono and several C# packages that aren't being built correctly at the moment, I haven't finished the changes yet, but hopefully will by the end of the month.

As far as binaries are concerned, they should be highly discouraged if the software can be built from source.  There are very few cases where any open source software should use pre-compiled binaries within nix.  The only valid case for this I have come across recently is electron (aka atom-shell) which would practically require rewriting their build system to build it on nix (although I think I can even get that to work).
