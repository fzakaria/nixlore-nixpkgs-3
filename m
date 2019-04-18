From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Thu, 18 Apr 2019 00:45:38 +0000
Message-ID: <59372.rc276483827@nixpkgs.nixlore.dev>
In-Reply-To: <59372.rc275120083@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev> <59372.rc275120083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#discussion_r276483827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -31,15 +40,35 @@ def main(max_workers, keep_going, packages):
> [...]
>                  try:
> -                    future.result()
> +                    p = future.result()
> +                    if commit and 'commit' in package['supportedFeatures']:
> +                        thread_name = package['thread']
> +                        worktree, lock = temp_dirs[thread_name]
> +                        changes = json.loads(p.stdout)
> +                        for change in changes:

I moved it to separate function. I am also thinking about switching from `ThreadPoolExecutor` to asyncio and https://pypi.org/project/asyncio-pool/
