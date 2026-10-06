From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] nixos/journald: add namespaces option
Date: Tue, 06 Oct 2026 15:29:50 +0000
Message-ID: <570239.rc4197248912@nixpkgs.nixlore.dev>
In-Reply-To: <570239.patch.f2e0a1ad94ad@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev> <570239.patch.f2e0a1ad94ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239#discussion_r4197248912
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006152950.Jsknh557VVEimVfgZWTcQ-DK2TH3dj-IBzlu0MmRHb4@z>

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -60,9 +60,46 @@ in
> [...]
> +              man page for available options.
> +            '';
> +            type = lib.types.submodule {
> +              freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
> +            };
> +          };
> +          # "keep" isn't systemd's default since v258, so set it explicitly for all namespaces.
> +          config.settings.Journal.Audit = lib.mkOptionDefault "keep";

From the man-page:

> Defaults to yes in the default journal namespace, and "keep" otherwise.

So I don't think that's needed?
