From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs: Fix TRAMP and enable nix-mode
Date: Sun, 03 Nov 2013 15:49:34 +0000
Message-ID: <1094.c27647068@nixpkgs.nixlore.dev>
In-Reply-To: <1094@nixpkgs.nixlore.dev>
References: <1094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1094#issuecomment-27647068
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm ... i like the idea. but i would propose two changes:
1. use add-to-list with an extra t argument, so it adds to the end of 'tramp-remote-path and doesn't overshadow a sensible other default
2. instead of explicitly adding "/run/cur.../bin". let's use the symbol 'tramp-own-remote-path . this makes tramp send "echo $PATH" through the connection first and uses this output in the place of the symbol. then, even ~/.nix-profile/bin is picked up correctly.

to summarise, let's use:
(eval-after-load 'tramp '(add-to-list 'tramp-remote-path 'tramp-own-remote-path t))

sorry, this comes a tad late.
