From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Fri, 02 Oct 2020 15:47:49 +0000
Message-ID: <86730.c702810124@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-702810124
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace How are you launching your terminal? I've found that terminals launched via a keyboard shortcut inherit from the systemd user service, and thus gain the appropriate environment variables. Launching via Gnome's application launcher inherits from gnome-shell, which does not have the envvar.
> 
> See [#99221 (comment)](https://github.com/NixOS/nixpkgs/issues/99221#issuecomment-702408038)

Interesting. My terminal is tilix and it was launched from gnome-shell. So I didn't do it via a shortcut.
I just not tested this in xterm and I can now reproduce. I wonder why the wrapped application has TZDIR but xterm didn't?
