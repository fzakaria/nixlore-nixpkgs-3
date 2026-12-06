From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shurectl: init at 2.21.2
Date: Sun, 06 Dec 2026 15:32:43 +0000
Message-ID: <594048.rc4817446896@nixpkgs.nixlore.dev>
In-Reply-To: <594048.rc4816991670@nixpkgs.nixlore.dev>
References: <594048@nixpkgs.nixlore.dev> <594048.rc4816991670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594048#discussion_r4817446896
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206153243.QhSrg96d_XWUWtfqcHZlYncodiMmIJAPYWmbeZUQ4zU@z>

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

Fixed
