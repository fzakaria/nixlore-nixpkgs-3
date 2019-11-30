From: "Latebricole" <Latebricole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: 9.04 -> 9.1
Date: Sat, 30 Nov 2019 22:16:48 +0000
Message-ID: <74752.c560025735@nixpkgs.nixlore.dev>
In-Reply-To: <74752@nixpkgs.nixlore.dev>
References: <74752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74752#issuecomment-560025735
X-GitHub-Login: Latebricole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also added a desktop entry for ghidra.

However, to get icons we need to extract and move the pngs from a .ico fil. 
This adds a dependency on imagemagick to extract them, which isn't ideal. Potentially icotool from icoutils could be used instead, which would likely be lighter dependency wise.
I also couldn't think of a more elegant way of copying over the files, which could probably also be improved.

I split this change into a separate commit, as it's a more contentious change than just updating. This change has also similarly been tested in the same environment.
