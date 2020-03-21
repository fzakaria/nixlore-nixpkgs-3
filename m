From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sat, 21 Mar 2020 00:08:07 +0000
Message-ID: <81626.c601960786@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-601960786
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elyhaka, hmm, I can't reproduce.

Now I had trouble with accounts-service (https://gitlab.freedesktop.org/accountsservice/accountsservice/issues/10). Accountsservice thought my main user was a system user which caused problems (deleting the line from the relevant line as described in the issue solved it for me).

If not the above, I'd guess there's a service which isn't shut down properly which then messes up things. Eg. I need to restart emacs daemon when switching between wayland and Xorg, so something like that but it causes a crash?

All logging should happen in `journalctl`, a first good limit on what to view is a boot boundary: `journalctl --boot`.
