From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Sun, 16 Feb 2014 10:18:56 +0000
Message-ID: <1756.c35181625@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-35181625
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest that `appendToName` produces `git-full-1.8.5.4` instead. Then `nix-env -u` will remain on this "slotted" versions, which is what users mostly expect. The downside is that it will let you install multiple slots, which will probably fail (unless you set priorities); but I'm not sure what it should do by default if you attempt such a thing.
