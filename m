From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as service -> replace emacs by emacsclient in relevant .desktop file
Date: Sat, 10 Feb 2018 08:03:10 +0000
Message-ID: <30396.c364634431@nixpkgs.nixlore.dev>
In-Reply-To: <30396@nixpkgs.nixlore.dev>
References: <30396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30396#issuecomment-364634431
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for beeing unclear about this issue.
There is no native `.desktop` launcher for `emacsclient`. However, I doub't that someone who uses `emacs` in daemon mode wants to start `emacs` itself - but that's the only possible action available from a desktop environment (per default). 

So, my suggestion is to replace the `emacs` binary by the `emacsclient` one in the regarding `/run/current-system/sw/share/applications/emacs.desktop` - causing any application launcher provided by the GUI to start an `emacsclient` which connects to the server instead of starting a new instance of `emacs`.

I think it's clever to use the already running `emacs` instead of spawning a new one (which takes a decent time on a heavily extended `emacs`). I think we could take advantage of this behavior on a context aware system like NixOS, since we have a way to determine whether an `emacs` daemon is running or not. Is it more clear now, what I'm about to suggest?
