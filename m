From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Fri, 15 Jun 2018 18:47:46 +0000
Message-ID: <42075.c397710668@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397710668
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, a lot of the trouble probably stems from this:
```
Traceback (most recent call last):
  File "/nix/store/6864ay4b9skqskzi4sszbyx8pycwy4pk-lutris-v0.4.18/lib/python3.6/site-packages/lutris/gui/lutriswindow.py", line 169, in <lambda>
    lambda *x: open_uri('https://lutris.net/user/register/')
  File "/nix/store/6864ay4b9skqskzi4sszbyx8pycwy4pk-lutris-v0.4.18/lib/python3.6/site-packages/lutris/util/system.py", line 387, in open_uri
    Gtk.show_uri(None, uri, Gdk.CURRENT_TIME)
GLib.Error: g-io-error-quark: Operation not supported (15)
```
