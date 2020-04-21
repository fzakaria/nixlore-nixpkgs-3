From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A declarative secure-by-default headless weechat
Date: Tue, 21 Apr 2020 13:52:44 +0000
Message-ID: <85080.c617194221@nixpkgs.nixlore.dev>
In-Reply-To: <85080@nixpkgs.nixlore.dev>
References: <85080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85080#issuecomment-617194221
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] weechat will reload on SIGHUP, and thus config changes can easily be enacted in Weechat via the usual NixOS/systemd workflow. [...]

Neat, this should help a lot.

> Can you explain a bit more why buffer notification settings would particularly benefit from being mutable?

There's nothing special about them, it was just an example. I frequently change per-buffer notification levels with aliases (`/subscribe`, `/unsubscribe`), and would like those changes to persist past restarts.

I'm not necessarily against adding this, but I encourage you (and other potential users) to test-drive it for a few months. As I implemented it, it was a pain to use, but the SIGHUP reloading without restart might make it Good Enough™.
