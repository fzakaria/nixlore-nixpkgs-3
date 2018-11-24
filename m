From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update.nix: Run update scripts in parallel
Date: Sat, 24 Nov 2018 14:44:16 +0000
Message-ID: <50977.rc236044469@nixpkgs.nixlore.dev>
In-Reply-To: <50977.rc236041464@nixpkgs.nixlore.dev>
References: <50977@nixpkgs.nixlore.dev> <50977.rc236041464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50977#discussion_r236044469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -0,0 +1,68 @@
> [...]
> +import os
> +import subprocess
> +import sys
> +
> +def run_update_script(package):
> +    print(f" - {package['name']}: UPDATING ...", file=sys.stderr)
> +
> +    subprocess.run(package['updateScript'], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, check=True)

Would not it be better to add shebang to the `update-python` script:

https://github.com/NixOS/nixpkgs/pull/50983/files#r236044493
