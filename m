From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Sun, 10 Dec 2017 19:49:19 +0000
Message-ID: <31540.c350576421@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-350576421
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Could you look in `dmesg` for something related to module loading when this service starts for the first time?
2. After starting `systemd-timesyncd` with `ProtectKernelModules=no`, could you restore `ProtectKernelModules=yes` and without rebooting the computer restart the service? Does it start this time?
