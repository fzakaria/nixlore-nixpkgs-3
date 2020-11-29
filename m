From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 16:57:31 +0000
Message-ID: <87661.c735423833@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735423833
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil the most ideal spot for `systemd` hardening is **upstream**. I understand it is not realistic to expect every upstream project to accept all hardening instantly, but that doesn't mean we shouldn't work toward it.

When you take in mind the perspective of a software project that has been around for 30+ years we have to keep a couple things in mind:
- `systemd` is still an infant
- software has been running perfectly fine for decades without `systemd` hardening before `systemd` came along
- `systemd` does a ton of things that software used to have to do itself (or still has to do if it wants to run on BSD, for example) so `systemd` might not be a priority

Sure, we want to harden services, but we don't need to do it overnight with a switch. We need to carefully review (ourselves, and have upstream do the same) what we turn on so [we stop breaking things](https://github.com/NixOS/nixpkgs/issues/103446) without realizing we have done so.
