From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 16:25:33 +0000
Message-ID: <45728.c417015801@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-417015801
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does that `weechat_fifo` work? Is it just a file in `/etc` that is "executed" by weechat at start?

There is the `--run-command` flag for weechat which could be used for a wrapper. I like the wrapper better because

- it works outside of nixos
- it works with home-manager
- it makes it possible to have multiple weechats with different configs
- it doesn't require a always-on weechat instance (although its still possible). Users can just start weechat normally

In that case we wouldn't need the `weechat-fifo` at all right? We could optionally also provide a module to add a weechat systemd service as done here, but that would be separate from the configuration. They could be combined through a `pkg` option of the module.
