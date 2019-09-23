From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to adjust laptop monitor brightness with plasma 5.16
Date: Mon, 23 Sep 2019 18:35:45 +0000
Message-ID: <69150.c534228135@nixpkgs.nixlore.dev>
In-Reply-To: <69150@nixpkgs.nixlore.dev>
References: <69150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69150#issuecomment-534228135
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see there is external monitor seems connected. At least - there is definitely setup for it. Maybe it is related to that, it should be relayted to some kind of a hardware state.

I used to debug X11 Desktop issues, by looking into `jounalctl -b`, `jounalctl -f` logs, maybe filtering by syslog message severity levels `-p 0...7`, filter by `-g X`, `-g xsession` `-g powerdevil`.

...

Well. I found a cause. It is an upstream issue:
https://bugs.kde.org/show_bug.cgi?id=398890

And also there CLI workaround command provided.

Somebody - mark it `upstream` and discussion should happen in that old bug tracker.
