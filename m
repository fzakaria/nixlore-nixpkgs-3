From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sun, 05 Apr 2020 07:27:28 +0000
Message-ID: <82455.c609372188@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-609372188
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and if i understand correctly the firmware package supplied with nixpkgs is 1.20190925 while 1.20200212 is available.
i think [this](https://github.com/raspberrypi/firmware/commit/d737daa826adaab8679f83018c3cdc8783d49b59) could be a potential candidate for the observed issues as a mode change occurs after the kernel is initialized (don't quote me on that).
maybe upgrading the raspberrypi firmware could resolve this?
