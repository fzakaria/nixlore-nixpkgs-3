From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 14:36:12 +0000
Message-ID: <44288.rc210621221@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210215837@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210215837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210621221
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    src = fetchFromGitHub {
> +        owner = "martinpaljak";
> +        repo = "GlobalPlatformPro";
> +        rev = "v${version}";
> +        sha256 = "0rk81x2y7vx1caxm6wa59fjrfxmjn7s8yxaxm764p8m2qxk3m4y2";
> +    };
> +
> +    patches = [ (writeText "${name}-version.patch" ''

That's not something that can be upstreamed, unfortunately. It's basically bypassing the build system, that attempts to run `git describe --tags --always --long --dirty` which fails due to `fetchFromGitHub` not keeping the git repo.

This patch hardcodes the output based on the `describeVersion` variable, which means it can't really be split into a separate file, or else the `describeVersion` would also have to be in this separate file, and an updater may easily forget to update it when bumping the `version`.

I've written a comment to explain it :)
