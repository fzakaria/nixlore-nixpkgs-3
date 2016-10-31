From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't log network rejects to console on NixOS ISO
Date: Mon, 31 Oct 2016 21:49:29 +0000
Message-ID: <19764.c257431123@nixpkgs.nixlore.dev>
In-Reply-To: <19764@nixpkgs.nixlore.dev>
References: <19764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19764#issuecomment-257431123
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally change `boot.consoleLogLevel` for my ISO images as seen at https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/installer/cd-dvd/iso-image.nix#L235, but I guess lowering it could hide more important system issues.

Edit: On the official ISO, `sysctl -w kernel.printk="3 4 1 3"` is enough to stop the spam... Source: http://superuser.com/questions/351387/how-to-stop-kernel-messages-from-flooding-my-console
