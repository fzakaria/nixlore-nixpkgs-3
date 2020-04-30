From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 will not power off on Ryzen 1700x
Date: Thu, 30 Apr 2020 04:46:53 +0000
Message-ID: <86360.c621609942@nixpkgs.nixlore.dev>
In-Reply-To: <86360@nixpkgs.nixlore.dev>
References: <86360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86360#issuecomment-621609942
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observed some problems with rngd blocking the poweroff process and on older generations my desktop (1700x, Asus 370 Pro) tended to reboot instead of shutting down. I disabled rngd with `security.rngd.enable=false`, the shutdown problem fixed itself recently. It may be worth it to check against the current latest kernel, instead of the latest stable kernel.
