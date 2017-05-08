From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/hardware/all-firmware: add enableAllUnfreeFirmware
Date: Mon, 08 May 2017 14:17:41 +0000
Message-ID: <25567.c299879487@nixpkgs.nixlore.dev>
In-Reply-To: <25567@nixpkgs.nixlore.dev>
References: <25567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25567#issuecomment-299879487
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I’d prefer for it to be explicit. By automatically including it when `allowUnfree` is set you suddenly depend on impurities. It will be very hard to debug why your system stopped working when you accidentally rebuild it with `allowUnfree` disabled once.

The more I think about it, the scarier it gets. I imagine removing some unfree package like `Skype`, thinking that I can remove the need for unfree packages, suddenly my wifi stops working and I *have no idea why*. Near un-debuggable.
