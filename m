From: "sasoiliev" <sasoiliev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.xkbOptions doesn't take effect
Date: Mon, 30 Aug 2021 23:26:53 +0000
Message-ID: <18173.c908776153@nixpkgs.nixlore.dev>
In-Reply-To: <18173@nixpkgs.nixlore.dev>
References: <18173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18173#issuecomment-908776153
X-GitHub-Login: sasoiliev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded my system to 21.05 (`21.05.2734.74d017edb67 (Okapi)`) and I'm facing this issue.

My X.org version is 1.20.11, I checked `/var/log/X.0.log` for anything related with no luck. The XKB options are present in the log file but they don't seem to take any effect in my session:

```
❯ setxkbmap -print
xkb_keymap {
	xkb_keycodes  { include "evdev+aliases(qwerty)"	};
	xkb_types     { include "complete"	};
	xkb_compat    { include "complete"	};
	xkb_symbols   { include "pc+us+bg(phonetic):2+inet(evdev)"	};
	xkb_geometry  { include "pc(pc104)"	};
};
```
