From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Mon, 08 Jun 2020 13:42:51 +0000
Message-ID: <56988.c640611368@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-640611368
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did apply @hedning's suggestion but unfortunately wayland still did not work.
Also my `.local/share/sddm/wayland-session.log` is empty.
To note that sddm's default `wayland-session` and `xsession` are wholly different.

https://github.com/sddm/sddm/blob/develop/data/scripts/Xsession
https://github.com/sddm/sddm/blob/develop/data/scripts/wayland-session 
Wayland's,after a  bit of initialization shared with xsession,jump straight to `exec "$@"`,while xsession first import a bunch of stuff from x-related files.

I don't know how that relates to wayland
