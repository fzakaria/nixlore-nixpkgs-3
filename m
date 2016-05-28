From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Sat, 28 May 2016 09:50:51 +0000
Message-ID: <15384.c222300181@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384#issuecomment-222300181
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a functional patch at https://github.com/fish-shell/fish-shell/pull/3071 that propagates TERMINFO\* from fish to curses right before initializing input. If TERMINFO is set early (i.e. in fish config), then it will be taken into account by curses. If upstream is too slow, we can also backport that patch.
