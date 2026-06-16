From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 16 Jun 2026 08:48:32 +0000
Message-ID: <24556.c4716651538@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-4716651538
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand, the pool import/export mechanism is simply a ZFS safeguard to prevent a pool from being imported on two systems at the same time, which would very likely corrupt the entire pool.

So that's the point. When this system shuts down, this system is no longer using that pool, and it should be safe for another system to import.

> However, the typical usage for ZFS pools is to stay imported between reboots.

So that's the "typical usage" consideration. While it is sensible to reduce surprises, it is still great to have an option to export it on exit, (especially since Nixpkgs 26.05 recommends `forceImportRoot = false`).
