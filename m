From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Sun, 28 Dec 2014 20:40:35 +0000
Message-ID: <5492.c68218712@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-68218712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix you propose would be very nice.

> The real (safe) fix seems to be modifying the modprobe patch so that it tries the following paths, picking the first that exists: `$MODULE_DIR`, `/lib/modules`, `/run/current-system/kernel-modules/lib/modules` (or "booted-system"?)

Or `current-system` if it matches running kernel version and
`booted-system` otherwise.

Would anyone even want the real answer — `latest-booted-kernel-system`?
