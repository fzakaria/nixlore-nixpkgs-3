From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: wait for the TAP device of each VLAN
Date: Wed, 23 Dec 2026 14:44:19 +0000
Message-ID: <595205.rc5034108929@nixpkgs.nixlore.dev>
In-Reply-To: <595205.patch.0ce09eb0bc05@nixpkgs.nixlore.dev>
References: <595205@nixpkgs.nixlore.dev> <595205.patch.0ce09eb0bc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595205#discussion_r5034108929
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
> @@ -147,11 +149,39 @@ def __init__(self, nr: int, tmp_dir: Path, logger: AbstractLogger):
> [...]
> +                return
> +            if time.monotonic() > deadline:
> +                self.logger.warning(
> +                    f"vde_plug2tap[{self.nr}] made no {self.tap_name} in {timeout}: "
> +                    f"containers on VLAN {self.nr} cannot reach the VMs"
> +                )
> +                return
> +            time.sleep(0.01)

Can we encounter a case where `socket_dir/ctl` exists, yet we returned due to the process stopping?

In that case we'd still end up with the logger claiming that the plug proc is up, yet it actually crashed.
