From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs-24.5-mac-5.9] Error building on OS X El Capitan
Date: Sat, 12 Sep 2015 00:18:11 +0000
Message-ID: <9329.c139691393@nixpkgs.nixlore.dev>
In-Reply-To: <9329@nixpkgs.nixlore.dev>
References: <9329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9329#issuecomment-139691393
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem is that Nix installs the OS X 10.9 SDK and command-line developer tools, but these don't work on OS X 10.11. I've created a fork that replaces these with the 10.11 tools, and this seems to fix most of the build problems I've been having with Nix on 10.11. However, there are currently other issues blocking some packages, e.g., #9707.
