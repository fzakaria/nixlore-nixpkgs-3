From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Delete systemConfig kernel parameter?
Date: Wed, 19 Aug 2020 11:09:11 +0000
Message-ID: <60184.c676160447@nixpkgs.nixlore.dev>
In-Reply-To: <60184@nixpkgs.nixlore.dev>
References: <60184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60184#issuecomment-676160447
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to have it kept, for backward-compatibility for those menu entries that actually need it, just in case (even if they are that old!). Please keep it!
> [...]

I think similar to how `systemd` breaking changes are handled with `init-interface-version` we could add a small file to new configurations, which tracks if we need to add `systemConfig` to the boot entry (maybe `init-interface-version` can be reused somehow?). The grub builder would then check if that file exists to determine whether it should add `systemConfig`.
Such a mechanism might become handy in the future as well, if the need should arise to make more changes.
