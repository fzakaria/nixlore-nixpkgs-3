From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update.nix: Run update scripts in parallel
Date: Sun, 25 Nov 2018 15:18:52 +0000
Message-ID: <50977.rc236077255@nixpkgs.nixlore.dev>
In-Reply-To: <50977.rc236041464@nixpkgs.nixlore.dev>
References: <50977@nixpkgs.nixlore.dev> <50977.rc236041464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50977#discussion_r236077255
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

Allowing lists will allow us to avoid needing derivations per package.
