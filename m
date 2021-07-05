From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 05 Jul 2021 12:50:51 +0000
Message-ID: <63720.c874087811@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-874087811
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae I would try a self-built image first if you have the resources to do so (qemu binfmt may work well). I booted a self-built image with `boot.kernelPackages = pkgs.linuxPackages_latest;` yesterday over USB on the 8GB edition so maybe that's also needed. AFAIR the Starting kernel... usually means the kernel has actually started (aah that's what the referenced comment says) but the display driver or whatever isn't able to boot. So maybe you also want to build an image with ssh if you would build one yourself.
