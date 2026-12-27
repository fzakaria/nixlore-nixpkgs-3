From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet-lsp: init at 0.0.13
Date: Sun, 27 Dec 2026 08:22:07 +0000
Message-ID: <607869.rc5065270754@nixpkgs.nixlore.dev>
In-Reply-To: <607869.patch.87fe0b82f341@nixpkgs.nixlore.dev>
References: <607869@nixpkgs.nixlore.dev> <607869.patch.87fe0b82f341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607869#discussion_r5065270754
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227082207.dBuOSk8SwWPttEB6qXW7PYXzIHSBm3x0dYhj6jTlw8k@z>

> diff --git a/pkgs/by-name/ja/janet-lsp/package.nix b/pkgs/by-name/ja/janet-lsp/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };

I’d remove this since we need to keep the updates above in sync with the lockfile
