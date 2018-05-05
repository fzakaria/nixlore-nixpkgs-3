From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 17:37:52 +0000
Message-ID: <40004.c386822483@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386822483
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the PR. Now consoles on `tty0` and `$qemuSerialDevice` will be enabled, with `tty0` being the preferred one - as long as `cfg.graphics` is `true` (the default). Otherwise, the console order will be reversed.
