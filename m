From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs daemon doesn't see SSH_AUTH_SOCK from gnupg
Date: Thu, 14 Feb 2019 15:17:53 +0000
Message-ID: <55733.c463665197@nixpkgs.nixlore.dev>
In-Reply-To: <55733@nixpkgs.nixlore.dev>
References: <55733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55733#issuecomment-463665197
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is clear: the above PR swapped `extraInit` with `interactiveShellInit`, which isn’t sourced for systemd daemons. I added the `SSH_AUTH_SOCK` portion to `extraInit` in my configuration.nix, which fixes the issue, but it’s pretty clear to me that `SSH_AUTH_SOCK` should be set in both interactive shells and systemd daemons.
