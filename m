From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Mon, 26 Oct 2015 02:08:07 +0000
Message-ID: <10261.c151002159@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-151002159
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem as @msteen: /proc/1/exe points to a bad path until the first time I restart systemd. (Note: I'm on release-15.09.)

Does anyone know enough about the boot process to shed some light on exactly how systemd is first invoked? I don't, but one theory is that systemd is first run from the initrd, and the initrd is lazily umounted, leading to the problem @cleverca22 pointed out. If so, maybe the initrd should instead run systemd from the root fs?
