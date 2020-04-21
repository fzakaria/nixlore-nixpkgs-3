From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Tue, 21 Apr 2020 19:54:11 +0000
Message-ID: <85707.c617379725@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617379725
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I literally just tried it, and gave up once I saw how many packages depend on libinput.

**Edit:** I just diffed `nixos-{19.09,20.03}/nixos/modules/services/x11/hardware/libinput.nix`, and the only real differences are that `Driver "libinput"` has been removed, and `MatchIsTouchpad "on"` has been replaced with `MatchDriver "libinput"`
