From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Fri, 23 Feb 2018 16:00:28 +0000
Message-ID: <19629.c368051434@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-368051434
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto You need `services.xserver.exportConfiguration = true;` in your nixos configuration, which will make sure `/etc/X11/xkb` is populated.
