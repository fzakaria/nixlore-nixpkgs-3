From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default.nix: More thoroughly explain the macOS upgrade process
Date: Thu, 06 Sep 2018 21:09:20 +0000
Message-ID: <46207.rc215779301@nixpkgs.nixlore.dev>
In-Reply-To: <46207.patch.5dd13aa023c9@nixpkgs.nixlore.dev>
References: <46207@nixpkgs.nixlore.dev> <46207.patch.5dd13aa023c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46207#discussion_r215779301
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/default.nix b/default.nix
> @@ -1,15 +1,26 @@
> [...]
> -    - Alternatively, with Nix > 2.0 `nix upgrade-nix' can be used to imperatively
> -      upgrade Nix. You may use `nix-env --version' to check which version you have.
> +    - If you have a multi-user Nix installation on macOS, update Nix by running:
> +
> +          sudo -i nix-store -r ${fallback-paths.x86_64-darwin};
> +          sudo -i ${fallback-paths.x86_64-darwin}/bin/nix-env --uninstall nix
> +          sudo -i ${fallback-paths.x86_64-darwin}/bin/nix-env -i ${fallback-paths.x86_64-darwin}
> +          sudo launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist

This might be more reliable `sudo launchctl remove org.nixos.nix-daemon`.
