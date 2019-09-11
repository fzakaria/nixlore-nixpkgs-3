From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Wed, 11 Sep 2019 13:21:07 +0000
Message-ID: <65661.c530377182@nixpkgs.nixlore.dev>
In-Reply-To: <65661@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#issuecomment-530377182
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn i got the information from this stackexchange answer :D

https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516059508

>I mean it doesn‘t really matter, but this PR actually lowered the default TimeoutStartSec for my containers and subsequently my containers now fail more often.

That was not my intention. Do you use NixOS stable or unstable? They might have different systemd versions.

>So I am wondering: What do you think about raising the timeout to 90s or making this option null-able and just not setting it by default to make sure we use the systemd default (even if they change it)?

When it's actually 90s, we might be fine with a null-able option. But since we depend on it, it might be more stable to set 90s as default. Would you create a PR for that? I can review it then.
