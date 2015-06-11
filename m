From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mariadb failing on darwin
Date: Thu, 11 Jun 2015 19:12:30 +0000
Message-ID: <8155.c111245901@nixpkgs.nixlore.dev>
In-Reply-To: <8155@nixpkgs.nixlore.dev>
References: <8155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8155#issuecomment-111245901
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe Did you run "patchPhase"? I assume you're using something like `nix-shell -A mariadb` to debug this?  It's that `prePatch` script in mariabd that changes `/usr/bin/libtool` to `libtool` so that the cmake hook won't later change it to `/var/empty`.

Still not building though...
