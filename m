From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: move zsh setopt
Date: Fri, 07 Jun 2019 23:17:02 +0000
Message-ID: <58012.c500067705@nixpkgs.nixlore.dev>
In-Reply-To: <58012@nixpkgs.nixlore.dev>
References: <58012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58012#issuecomment-500067705
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the change itself seems reasonable. IMHO the `setopt` option is mainly intended to configure options that will be available when actually using zsh.

However this may break setups where scripts e.g. in `interactiveShellInit`rely on several options being set, so I'd add a changelog entry (probably even in the section for breaking changes) and then this should be mergable IMHO.
