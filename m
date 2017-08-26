From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Broadcom 4331 firmware does not always load
Date: Sat, 26 Aug 2017 13:32:28 +0000
Message-ID: <28567.c325127884@nixpkgs.nixlore.dev>
In-Reply-To: <28567@nixpkgs.nixlore.dev>
References: <28567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28567#issuecomment-325127884
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhhh. I didn't know about the `b43` driver. I would have used it instead.

I removed the `wl` driver to allow the `b43` driver to take over, also adding this to my config:

`networking.enableB43Firmware = true;`

So far so good. Thank you @dezgeg
