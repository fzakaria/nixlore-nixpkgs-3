From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cask install doesn't install deps already installed by nix
Date: Sat, 21 Oct 2017 14:36:48 +0000
Message-ID: <30567.c338407029@nixpkgs.nixlore.dev>
In-Reply-To: <30567@nixpkgs.nixlore.dev>
References: <30567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30567#issuecomment-338407029
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was embarrassing. This wasn't an issue with Cask. Cask isn't installing request because it's already installed and doesn't need it. The no such file or directory is due to a broken shebang in buttercup that I install with cask (therefore it can't be fixed by nix). I've put a pull request here to resolve this issue. https://github.com/jorgenschaefer/emacs-buttercup/pull/117
