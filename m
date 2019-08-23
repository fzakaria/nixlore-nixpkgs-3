From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Fri, 23 Aug 2019 09:19:37 +0000
Message-ID: <49415.c524241541@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-524241541
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that NixOS forces Consul to be restarted (even if it is server), we can adapt consul module to prevent such. Set [`skip_leave_on_interrupt = false`](https://www.consul.io/docs/agent/options.html#skip_leave_on_interrupt), remove ExecStop (so stopping/leaving will be done using SIGINT) and set `systemd.services.consul.stopIfChanged = false;` (so stop&start are combined into single restart). I assume that single `restart` won't have such side effects.

But yeah, this is very service related and looks quite like a hack.
