From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux_*_hardened: refactor update script
Date: Sun, 03 May 2020 11:55:58 +0000
Message-ID: <86074.rc419092790@nixpkgs.nixlore.dev>
In-Reply-To: <86074.rc419057036@nixpkgs.nixlore.dev>
References: <86074@nixpkgs.nixlore.dev> <86074.rc419057036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86074#discussion_r419092790
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
> @@ -0,0 +1,272 @@
> [...]
> +HARDENED_PATCHES_PATH = HERE / "patches.json"
> +MIN_KERNEL_VERSION: Version = [4, 14]
> +
> +
> +def run(*args: Union[str, Path]) -> subprocess.CompletedProcess[bytes]:
> +    try:
> +        return subprocess.run(
> +            args, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,

Done, thanks for the suggestion!
