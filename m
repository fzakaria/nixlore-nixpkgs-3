From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Thu, 17 Nov 2016 21:24:34 +0000
Message-ID: <20471.c261374012@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261374012
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar could it be that this is now doing a lot more work in qemu on EC2? Keep in mind that EC2 doesn't support nested virtualization, so everything that happens inside the VM is fully emulated and obscenely slow. That's why I keep pushing for ways to build images that don't involve any VM, because everything I do is in EC2 😄
