From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Tue, 03 Dec 2019 00:57:06 +0000
Message-ID: <74847.c560948931@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-560948931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of `GDBus.Error:org.freedesktop.DBus.Error.NotSupported: Changing system settings via systemd is not supported on NixOS.`, networkmanager probably uses systemd for this and it's patched out in our fork.
