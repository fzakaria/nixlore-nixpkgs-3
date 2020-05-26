From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Request ZFS/LUKS passwords via Plymouth
Date: Tue, 26 May 2020 13:44:24 +0000
Message-ID: <88789.c634034076@nixpkgs.nixlore.dev>
In-Reply-To: <88789@nixpkgs.nixlore.dev>
References: <88789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88789#issuecomment-634034076
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works with luks, but this breaks scaling in plymouth during boot for me. Prior to enabling this, regardless of whether I used hidpi console fonts, plymouth would always scale "correctly", during boot and shutdown. Now it only does so during shutdown.

Setting `DeviceScale` (previously completely unset) in `/etc/plymouth/plymouthd.conf` affects shutdown scaling but not boot scaling, so this could just be a plymouth bug.
