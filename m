From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A declarative secure-by-default headless weechat
Date: Tue, 22 Sep 2020 11:43:09 +0000
Message-ID: <85080.c696668139@nixpkgs.nixlore.dev>
In-Reply-To: <85080@nixpkgs.nixlore.dev>
References: <85080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85080#issuecomment-696668139
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 20.09 includes weechat 2.9, which supports the `--stdout` flag, so weechat-headless can output via journald. This allows us to make the weechat directory read-only/transient (either way stops weechat-headless from overwriting config and thus preserves purity), while preserving stdout-style logging.

> I'm not necessarily against adding this, but I encourage you (and other potential users) to test-drive it for a few months. As I implemented it, it was a pain to use, but the SIGHUP reloading without restart might make it Good Enough™.

I agree, and so I'll close this. If I ever get around to publishing my proposed weechat-headless, I'll link it here.

For now, here's what it looks like in nixos 20.09: https://gist.github.com/tomfitzhenry/917082fe061a940ef01029c838805f39
