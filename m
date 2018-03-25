From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out why tests.gnome3-gdm are timing out
Date: Sun, 25 Mar 2018 18:02:03 +0000
Message-ID: <37642.c375990203@nixpkgs.nixlore.dev>
In-Reply-To: <37642@nixpkgs.nixlore.dev>
References: <37642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37642#issuecomment-375990203
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the test have been broken for a very long time: https://hydra.nixos.org/build/71887078

Could it be a problem with unepexpected DISPLAY. GDM hangs around on `:0` spawning gnome-shell on a new X server on `:1`. Might explain the `machine# xwininfo: error: unable to open display ":0.0"`?
