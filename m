From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Thu, 29 Oct 2026 09:12:28 +0000
Message-ID: <576743.rc4410513695@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.5bb7f72f8e4c@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.5bb7f72f8e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4410513695
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029091228.4yv8vanTQp7mixkAeaiW5h1YeR6sZW8kCiclQ4Sr_q8@z>

> diff --git a/pkgs/by-name/mi/mitos-unwrapped/package.nix b/pkgs/by-name/mi/mitos-unwrapped/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    desktopItems = [ "${finalAttrs.src}/contrib/Mitos.desktop" ];
> +
> +    postInstall = ''
> +      installShellCompletion contrib/completion/ms.{bash,fish,zsh}
> +    '';
> +
> +    nativeInstallCheckInputs = [ versionCheckHook ];
> +    # ms panics without a home dir before handling --version, fixed upstream

Not a blocker if you remember about it but I would add a TODO linking the PR and saying to drop this once it reaches a new releases.
