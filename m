From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Thu, 08 Oct 2026 23:26:19 +0000
Message-ID: <560660.c6071048521@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#issuecomment-6071048521
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008232619.UDHwQAaDuAyZiDrjxBGjwxMzEMd5w9EoosSz9Yp_5Mw@z>

Added VM regression coverage for wired virtio NICs with systemd's predictable names (`enp0s2` and `enp0s8`), restarting existing instances, and explicit-interface precedence. The expanded `nixosTests.supplicant` passes on x86_64-linux with three VMs (45.67s test script). The test also waits for the asynchronous udev-triggered start to complete, avoiding a race in the recovery assertion.

The real-hardware report needs the `udevadm info`/`udevadm test` and `systemctl status` output from the September 20 request to compare rule matching and service startup against this case. That hardware-specific diagnosis remains open.

Maintenance and test coverage assisted by Codex (GPT-6).
