From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Sat, 13 Feb 2016 16:11:59 +0000
Message-ID: <12969.c183696945@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-183696945
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's worth adding to the default `unpackPhase` (mostly because we'll probably package apps differently from most packages anyway, and we're not building from source), but as a feature (under a separate name) it's generally useful.

As an aside, I don't think we should use `hdiutil` or mounting for this. `libdmg-hfsplus` works fine for this sort of thing, is already packaged in nixpkgs, and doesn't require breaking out of the sandbox.
