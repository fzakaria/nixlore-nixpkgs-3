From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shurectl: init at 2.21.2
Date: Sun, 06 Dec 2026 13:34:09 +0000
Message-ID: <594048.rc4816991670@nixpkgs.nixlore.dev>
In-Reply-To: <594048.patch.55ecd346512b@nixpkgs.nixlore.dev>
References: <594048@nixpkgs.nixlore.dev> <594048.patch.55ecd346512b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594048#discussion_r4816991670
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206133409.kihI1gq4F5t1Z0ulaU3JkYzvH7nwH5b2mntWAr6T8nc@z>

> diff --git a/pkgs/by-name/sh/shurectl/package.nix b/pkgs/by-name/sh/shurectl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  # The mock-device integration tests need a feature not enabled in release builds.
> +  checkFeatures = [ "qa" ];
> +
> +  # The PTY smoke test uses HOME as the child process's working directory.
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"

Prefer using `writableTmpDirAsHomeHook` in `nativeCheckInputs`.
