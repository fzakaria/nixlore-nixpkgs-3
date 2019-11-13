From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak-builder rofiles-fuse not available, doing without
Date: Wed, 13 Nov 2019 19:32:29 +0000
Message-ID: <73325.c553562938@nixpkgs.nixlore.dev>
In-Reply-To: <73325@nixpkgs.nixlore.dev>
References: <73325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73325#issuecomment-553562938
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piotr-szegda We patch the paths to the executables to be hardcoded, so the program doesn't have to rely on something like ostree being installed.

I believe one path isn't hardcoded with the current patch
* https://github.com/flatpak/flatpak-builder/blob/1.0.9/src/builder-context.c#L259

That looks it up in PATH, probably why it was working once you installed it.
