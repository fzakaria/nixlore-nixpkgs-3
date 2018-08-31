From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs magit-todos: git not found
Date: Fri, 31 Aug 2018 18:17:31 +0000
Message-ID: <45868.c417749411@nixpkgs.nixlore.dev>
In-Reply-To: <45868@nixpkgs.nixlore.dev>
References: <45868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45868#issuecomment-417749411
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a common pitfall with emacs packages missing build inputs others than emacs packages. Latter are identified by emacs2nix, but external dependencies. Please try out the following approach [like magit](https://github.com/NixOS/nixpkgs/blob/23340918d97df787735b62b50090db72a69c8dc4/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix#L151). A PR is always welcome ;)
