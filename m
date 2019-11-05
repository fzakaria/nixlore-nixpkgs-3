From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos integration test ports
Date: Tue, 05 Nov 2019 16:04:11 +0000
Message-ID: <72835.rc342647070@nixpkgs.nixlore.dev>
In-Reply-To: <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
References: <72835@nixpkgs.nixlore.dev> <72835.patch.45b339b73638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72835#discussion_r342647070
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -642,6 +655,27 @@ def wait_for_x(self):
> [...]
> +                    "Last chance to match {} on the window list,".format(regexp)
> +                    + " which currently contains: "
> +                    + ", ".join(names)
> +                )
> +            return any(pattern.search(name) for name in names)
> +
> +        with self.nested("Waiting for a window to appear"):
> +            retry(window_is_visible)

Can we inline the window_is_visible function in a lambda here maybe?
Is that log line present in the perl code too?
