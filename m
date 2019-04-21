From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: init at 1.3.7
Date: Sun, 21 Apr 2019 23:23:29 +0000
Message-ID: <52988.c485289979@nixpkgs.nixlore.dev>
In-Reply-To: <52988@nixpkgs.nixlore.dev>
References: <52988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52988#issuecomment-485289979
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes exactly, calling modprobe.
But if we rely on `boot.extraModulePackages` we'd have to make it a module which is not the right thing to do because using chipsec is a one-off kind of thing.

But can you just default to building the driver on Linux? I don't think you can, because you also need to get the exact kernel passed that used on the system. Hence `linuxPackagesFor` to build it for a specific kernel version.

Is there precedent? Is there another package that's not just a kernel module but a program that brings its own kernel module that we package but don't have a NixOS module for? P.S. Looks like `sysdig` is in a similar situation.

Otherwise I think it's fine like this. We'll have to hope that people are looking for the `linuxPackages.chipsec` attribute if they notice that `chipsec` doesn't include the driver.
