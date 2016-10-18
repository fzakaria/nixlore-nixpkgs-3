From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Tue, 18 Oct 2016 23:45:37 +0000
Message-ID: <19629.c254671284@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-254671284
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably has not worked before my patch: [localectl source](https://github.com/systemd/systemd/blob/cf647b69baee4c478d3909c327e3d917e1563f44/src/locale/localectl.c#L397)

Fixing this to read from `/etc/X11/xkb/..` should be straight forward.
Having systemd depend on xkb seems like a bad idea to me.
