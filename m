From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tmux Copy/Paste/Scroll in Darwin
Date: Wed, 30 Oct 2019 03:22:46 +0000
Message-ID: <71810.c547722666@nixpkgs.nixlore.dev>
In-Reply-To: <71810@nixpkgs.nixlore.dev>
References: <71810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71810#issuecomment-547722666
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you installed `reattach-to-user-namespace`?  Clipboard access does not work in shells in tmux under Mac OS without it.  It looks like the `yank` plugin will detect it in the path automatically, but I would recommend setting `reattach-to-user-namespace -l my-shell` as tmux's `default-command`.

If that's not it, what happens instead of the "Expected behavior"?
