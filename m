From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.22.2
Date: Fri, 27 Nov 2026 15:32:25 +0000
Message-ID: <553137.rc4721201039@nixpkgs.nixlore.dev>
In-Reply-To: <553137.rc4719785866@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev> <553137.rc4719785866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#discussion_r4721201039
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127153225.Vz1B9LiYfBmuv14TiyJTpYPAZOG6IOKPo3P5EFZ3Fuc@z>

> diff --git a/pkgs/by-name/ne/neon-cli/package.nix b/pkgs/by-name/ne/neon-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "9.10.0";
> +
> +  # Source: pre-built npm tarball plus a vendored package-lock.json. The
> +  # tarball has the dist/ pre-built by tsdown (the monorepo's `pnpm build`
> +  # produces the same output, but building it from source in nix had a
> +  # pnpm-10 + offline-filter issue that left wsl-utils uninstalled for the
> +  # cli's `open` import). The lockfile is vendored because nixpkgs builds
> +  # are sandboxed and cannot run `npm install` to generate one.

@SuperSandro2000 okay. Fair enough, so now the package builds from source and the lock file dependency was removed. Sending back to you for review
