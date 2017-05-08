From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Mon, 08 May 2017 15:20:18 +0000
Message-ID: <24172.c299897697@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-299897697
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looks like conflict with `getty@tty1.service` is not the right solution. It breaks when running `nixos-rebuild switch`. It is caused by calling `systemctl start getty.target` from `swith-to-configuration` script. This forces the system to stop GDM, start getty@tty1, stop getty@tty1 and start GDM again which sometimes fails.

However, GDM can be compiled to start on different vt than tty1 and that seems to work fine. So I am running GDM on tty7.
