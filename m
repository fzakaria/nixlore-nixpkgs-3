From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jellyfin-mpv-shim: init at 1.4.1
Date: Tue, 10 Mar 2020 18:38:41 +0000
Message-ID: <81817.c597247695@nixpkgs.nixlore.dev>
In-Reply-To: <81817@nixpkgs.nixlore.dev>
References: <81817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81817#issuecomment-597247695
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `jinja2` and `pywebview` because they are required for the "Display Mirroring" functionality of `jellyfin-mpv-shim`.

But this is currently not working, because `pywebview` needs some GTK/QT dependencies - but i am not very familiar in this area. (ref: https://pywebview.flowrl.com/guide/installation.html#linux)

----

Without `pywebview` at least the GUI configuration wizard and the base functionality (without "Display Mirroring") is working.
