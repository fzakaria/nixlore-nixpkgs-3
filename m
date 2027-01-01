From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: transient network errors during response body reads bypass retries
Date: Fri, 01 Jan 2027 23:39:46 +0000
Message-ID: <608320.c8293780310@nixpkgs.nixlore.dev>
In-Reply-To: <608320@nixpkgs.nixlore.dev>
References: <608320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608320#issuecomment-8293780310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@init0-lux I see you're struggling a bit with the PR base branch.

Your PR is *not* a mass-rebuild, as virtually all usages of your change are masked by "fetching" derivations' *fixed* outputs.
That means the actual builds are not affected by your changes (thanks to [masking](https://nix.dev/manual/nix/2.36/store/derivation/outputs/input-address.html#input-masked-drv) if you want to get in the weeds with it ;) )
As such, a simple PR on top of master should do the job without causing a mass rebuild.

If the tooling does indicate mass-rebuild anyway, that's worth a quick sanity check: does Nix actually rebuild if you `nix-build -A firefox`, for example? If not, we have a bug in the tooling where it compares drv hashes instead of output hashes.
