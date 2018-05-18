From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: init at 0.52
Date: Fri, 18 May 2018 17:47:20 +0000
Message-ID: <40730.c390282197@nixpkgs.nixlore.dev>
In-Reply-To: <40730@nixpkgs.nixlore.dev>
References: <40730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40730#issuecomment-390282197
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin build seems to require a -Wno-error=...

Hmm, googling around turned up various things suggesting that `fdatasync` is not actually supported (which is why it's not declared) but it does exist as a symbol in `libSystem`?

* https://bugs.freedesktop.org/show_bug.cgi?id=74873
* https://cmake.org/Bug/print_bug_page.php?bug_id=10044

So my idea was to avoid it on Darwin regardless of what the configure check reports (perhaps the check needs `-Werror` or something?)....

Does that sound good to you?
