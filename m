From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: API_ID_PUBLISHED_FLOOD at Telegram Desktop (api_id override?)
Date: Wed, 06 Feb 2019 20:34:13 +0000
Message-ID: <55271.c461177018@nixpkgs.nixlore.dev>
In-Reply-To: <55271@nixpkgs.nixlore.dev>
References: <55271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55271#issuecomment-461177018
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bringing this up. I was hoping this would be fine for now and it's good to know that it causes some problems (again...).

### Regarding the current situation

Unfortunately, the current way of obtaining an API ID doesn't work well for Linux distributions:
1) The API ID must be tied to a personal account (phone number) and we cannot request one for NixOS (I've tried to contact the Telegram team via multiple channels without any success so far...).
2) https://my.telegram.org/apps states: "It is forbidden to pass this value to third parties." which would obviously be a requirement for us (to put it into `nixpkgs`).

The following options would be available:
1) We use the extracted API ID from Telegram Desktop: https://git.archlinux.org/svntogit/community.git/commit/trunk?h=packages/telegram-desktop&id=c60c8767fdc5876b4a990bac80404e88fd9b52c4
2) We use the API ID from Debian (wouldn't do that without their approval): https://salsa.debian.org/debian/telegram-desktop/commit/fc149cad60ffdd5475290520f29b02fdcebc2480
3) Someone (community member) provides an API ID for NixOS.

But since none of the above options is really satisfying / legally correct I decided to kept the default API ID for now.

### Regarding your comment

> There's not much disk space and confidence to keep unstable channel constantly upgraded just because of one particular parameter.

Not sure what you mean by that.

> I suggest implementing an override for the `tdesktop` package, which enables for users to provide their own `api_id` and `api_hash` just to comply with Telegram's terms of use.

That would certainly be possible (no objections), but (IIRC) the `api_id` and `api_hash` are currently always statically compiled into Telegram Desktop, which can easily take 30-60 minutes to compile (depending on the machine). To make this a viable option we'd have to write a custom patch to e.g. read these parameters at run-time from a file (and use a wrapper to avoid having to recompile everything).
