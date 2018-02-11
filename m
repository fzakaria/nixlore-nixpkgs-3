From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Sun, 11 Feb 2018 19:40:15 +0000
Message-ID: <32279.c364780796@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-364780796
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's not the correct solution, as systemd/systemd#6342 reverted linking the user keyring to the session keyring for all services (as making `pam_keyinit.so` default does) on security grounds.

I've filed upstream issue systemd/systemd#8159 for a more targeted solution, matching the approach taken in systemd/systemd#6832 for services.
