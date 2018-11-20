From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All uses of StartLimitInterval in NixOS are wrong
Date: Tue, 20 Nov 2018 00:13:00 +0000
Message-ID: <45786.c440088882@nixpkgs.nixlore.dev>
In-Reply-To: <45786@nixpkgs.nixlore.dev>
References: <45786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45786#issuecomment-440088882
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [1] the `StartLimitInterval` property was moved from `[Service]` to `[Unit]`, but "For compatibility the four options may also be configured in the [Service] section still, but we only document them in their new section [Unit]." According to [2] the new `StartLimitIntervalSec` property is only valid in `[Unit]`.

I agree we should use `StartLimitIntervalSec`, but it looks like the old property still works in both locations. Could we close this in favor of #45785 as the current usage has the intended effect?

[1] https://github.com/systemd/systemd/commit/6bf0f408e4833152197fb38fb10a9989c89f3a59
[2] https://lists.freedesktop.org/archives/systemd-devel/2017-July/039255.html
