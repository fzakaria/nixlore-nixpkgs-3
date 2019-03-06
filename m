From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ipv6 support broken in 19.03
Date: Wed, 06 Mar 2019 19:01:34 +0000
Message-ID: <56822.c470232809@nixpkgs.nixlore.dev>
In-Reply-To: <56822@nixpkgs.nixlore.dev>
References: <56822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56822#issuecomment-470232809
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this bug. The problem is that the `ipv6` module is not actually loaded. It works with `boot.initrd.kernelModules = [ "ipv6" ];`.

The regression is either in `boot.inird.availableKernelModules` or `iproute2` (assuming `iproute2` has to request that the `ipv6` module will be loaded - unfortunately I do not know how this mechanism works).
