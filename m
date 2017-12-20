From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: libQt5Qml segfault at startup
Date: Wed, 20 Dec 2017 14:48:41 +0000
Message-ID: <32577.c353082340@nixpkgs.nixlore.dev>
In-Reply-To: <32577@nixpkgs.nixlore.dev>
References: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577#issuecomment-353082340
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After a reboot it crashes, even if I had run rm -fr $HOME/.cache/*/qmlcache before running systemctl restart display-manager.

Just making sure I understand correctly: if you remove the cache and run `nixos-rebuild switch`, then it works, but if you reboot, it crashes even if you remove the cache? That's *weird*.

Are you still using `NixOS 18.03.git.8bc0bf6`? Since you reported this issue, there has been an unstable channel update that carries Qt 5.9.3 which doesn't have the cache bug at all. I'm not sure that would help you, though, because it seems like something is happening on top of the cache bug.
