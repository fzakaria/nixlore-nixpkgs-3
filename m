From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr, /etc, etc. paths in Zotero
Date: Thu, 15 Oct 2015 14:34:54 +0000
Message-ID: <10355.c148405124@nixpkgs.nixlore.dev>
In-Reply-To: <10355@nixpkgs.nixlore.dev>
References: <10355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10355#issuecomment-148405124
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, Zotero uses (at least) the "pdftext" and "pdfinfo" commands. It provides an action in Tools -> Preferences -> Search to download pre-build binaries of these tools, but they fail with a "No such file or directory" error (presumably due to assuming a dynamic library path which doesn't exist on NixOS).

I tried swapping out these downloaded binaries for symlinks into /nix/store. The pdftext tool seems to work, but pdfinfo just prints a usage message (presumably because it's being called with an extra argument, rather than just the PDF)
