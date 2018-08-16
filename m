From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:12:28 +0000
Message-ID: <44288.rc210635449@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210215837@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210215837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210635449
X-GitHub-Login: timokau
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

Oh, that makes sense. But while this exact change cannot be upstreamed, we should notify upstream that relying on `git describe` is not ideal. Maybe they'll change it (why do they actually need that?) or at least provide a nicer way to override it at build time.

Generating a patch based on a template seems a bit fishy to me, but I can't think of a better solution either.
