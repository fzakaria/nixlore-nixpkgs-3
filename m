From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Sun, 29 Jan 2017 23:36:11 +0000
Message-ID: <22241.c275955701@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-275955701
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks.  I generalised `fglrxCompat` to `abiCompat`, and used it for both drivers.  I know xorg is still 1.18 in this branch, but it should now survive an update.  BTW I couldn't actually build fglrx for either linux 4.4 or 4.9 due to compile errors in the kernel module.

@plchldr I applied a patch someone sent me for the arch driver.  It'll probably clean it up a bit, but it's very simple, and it now builds on 4.9.6.  I get a KMS switch on tty, but X crashes in the dri driver: http://ix.io/1RrB.
