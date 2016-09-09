From: "devoid" <devoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't control kernel module load order
Date: Fri, 09 Sep 2016 23:41:04 +0000
Message-ID: <18473.c246069509@nixpkgs.nixlore.dev>
In-Reply-To: <18473@nixpkgs.nixlore.dev>
References: <18473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18473#issuecomment-246069509
X-GitHub-Login: devoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update on this, I was able to get pci-stub to bind to the desired graphics card by adding the kernel module to the `boot.initrd.kernelModules` so that it loads before any other modules. Reading through the systemd notes on kernel module initialization it may not be possible to have any more fine-grained control than this.
