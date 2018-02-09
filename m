From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox has broken U2F support
Date: Fri, 09 Feb 2018 13:49:10 +0000
Message-ID: <34747.c364438199@nixpkgs.nixlore.dev>
In-Reply-To: <34747@nixpkgs.nixlore.dev>
References: <34747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34747#issuecomment-364438199
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Edit:* apologies, I haven't noticed that you wrote Chromium works on the same machine, meaning it's probably not the permissions. I'll keep the comment, just in case, though.

------

I believe this is caused by `/dev/hidraw*` permissions. I've just tried with Ledger Nano S, and got the same error 1. After `sudo chmod 0777 /dev/hidraw*` (which is **NOT** a proper solution but only a crude and insecure workaround) I got the page working (device prompted me to authorize, etc etc).

There is https://github.com/amluto/u2f-hidraw-policy which tries to detect U2F devices (Yubikey, Ledger, etc) and sets `ID_U2F_TOKEN=1` and `ID_SECURITY_TOKEN=1` on such, so udev can apply `uaccess` rule (haven't found where this is supposed to actually happen, could be a Fedora/RH-specific thingy, not sure)
