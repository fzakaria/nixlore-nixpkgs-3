From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Tue, 30 Jan 2018 14:32:07 +0000
Message-ID: <17372.c361610499@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-361610499
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing you installed `cvs` using `nix-env` before we fixed the High Sierra support, and the old one is still around? The version of CVS isn't what matters here, but more the toolchain it was built with, which wouldn't be reflected in anything but its store hash.

I'd try getting rid of it and reinstalling it now that you're on a recent channel.
