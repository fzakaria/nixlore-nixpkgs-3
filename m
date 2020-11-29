From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 17:45:48 +0000
Message-ID: <87661.c735430304@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735430304
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Infinisil the most ideal spot for `systemd` hardening is **upstream**. I understand it is not realistic to expect every upstream project to accept all hardening instantly, but that doesn't mean we shouldn't work toward it.

Yes agreed, hardening from upstream is nice. But this doesn't conflict with this PR at all. Just because upstream doesn't harden doesn't mean we can still do so in NixOS.

>   * software has been running perfectly fine for decades without `systemd` hardening before `systemd` came along

Of course software runs fine if they have all the privileges, but that's not really a good thing. But in any case, this also doesn't conflict with this PR. Unless `"full"` is used, services will still continue working. These sandbox settings are opt-in first and foremost, no defaults are changed.

> Sure, we want to harden services, but we don't need to do it overnight with a switch. We need to carefully review (ourselves, and have upstream do the same) what we turn on so [we stop breaking things](https://github.com/NixOS/nixpkgs/issues/103446) without realizing we have done so.

Again, this PR won't break anything*. This only allows opt-in to secure defaults.

*: Actually one exception is when an upstream update needs new privileges. If the `sandbox` option is used, such a case might cause the update to break. But actually this is not such a bad thing, because upstream requiring new privileges should be looked at carefully.
