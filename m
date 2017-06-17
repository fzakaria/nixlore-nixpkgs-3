From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux-testing-bcachefs: init at 87a9a6e
Date: Sat, 17 Jun 2017 16:41:38 +0000
Message-ID: <25603.c309225859@nixpkgs.nixlore.dev>
In-Reply-To: <25603@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603#issuecomment-309225859
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this for some time now.

Having a bcachefs `/` partition works when you have an ext4 `/boot`.

Manually mounting a bcachefs partition that is replicated over multiple devices works also. Slow mounting speed is a known issue.

Having this bcachefs partition in `/etc/nixos/hardware-configuration.nix` so it get's automatically mounted at boot time don't work. It times out (after 1m30s) and boot fails. What is strange since manually mounting took just 22 seconds.

@Mic92 But i would say this is ok for now and can get merged.
