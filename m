From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 17:27:10 +0000
Message-ID: <25838.c302165158@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302165158
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC gtk+2 won't search through any of `$XDG_DATA_DIRS` but has hardcoded list of folders `~/.themes` and `$GTK_DATA_PREFIX/share/themes` (`$GTK_DATA_PREFIX` must contain a single path I think).
Did you install gtk system wide or into your profile?
The issue then is that you can't have both in a single profile due to collisions.
