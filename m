From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd.nix:_don=E2=80=99t_require_online?= =?utf-8?q?_for_multi-user.target?=
Date: Thu, 06 Aug 2020 20:19:36 +0000
Message-ID: <86273.c670171915@nixpkgs.nixlore.dev>
In-Reply-To: <86273@nixpkgs.nixlore.dev>
References: <86273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86273#issuecomment-670171915
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it was reverted but there's another PR to bring it back (https://github.com/NixOS/nixpkgs/pull/86484) so I wanted to raise my concerns in the main discussion here.

Indeed you shouldn't have to wait. But I haven't yet seen any evidence that we are. Setting `multi-user.target` `Wants=` `network-online.target` does **not** in itself cause the login screen (or anything else) to wait for the network. If you are measuring a real delay here (again, with a clock, not with systemd's numbers) we need to figure out why.

The output of `systemd-analyze blame` isn't diagnostic here. It shows the complete time taken to reach default.target, but the system can be up and usable minutes before that. Reaching default.target means that all desired services are running, not just those that are required to use the machine.

You want to find the time taken to reach the unit you actually care about, which is the login screen. You could try looking at the output of `systemd-analyze critical-chain display-manager.service` and `systemd-analyze critical-chain systemd-user-sessions.service`. That might be more informative.

---

I think you might be a bit mixed up with requirements and ordering dependencies?  The two are completely orthogonal. If you have even a single service that wants `network-online`, and you want that service in your `default.target`, then whether `multi-user.target` wants `network-online` or does doesn't make any difference. Either a unit is wanted or it isn't. It doesn't matter which units want it or why.

Moreover, a dependency cannot cause a delay; only an ordering can cause a delay. `network-online` cannot delay X11 unless X11 is ordered after it. On my system that is not the case. If it is on yours, please post the output of the commands I've suggested so we can see why.

> this can easily be 10+.

What can? What are you measuring?

---

Also: It's fine if people want to change the dependency on `network-online` to a dependency on `network`, if they like that it gives happy placebo numbers in `systemd-analyze blame`. Just don't remove it altogether.
