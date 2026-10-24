From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Sat, 24 Oct 2026 20:22:41 +0000
Message-ID: <566470.rc4368400602@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4368400602
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024202241.rMy4px5N3rWT3OG5FOilNXzkbech-zF-uLuLXCoIVZA@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,80 @@
> [...]
> +        User = cfg.user;
> +        WorkingDirectory = "~";
> +        ExecStart = "${lib.getExe' cfg.package "t3"} serve --host ${utils.escapeSystemdExecArg cfg.host} --port ${toString cfg.port}";
> +        LogFilterPatterns = [
> +          "~^Token: "
> +          "~^Pairing URL: "
> +          "~[█▀▄]"
> +        ];

Since the startup pairing credentials are filtered from the journal, could we also make `cfg.package` available in the configured user’s PATH and document running t3 auth pairing create as that user? Currently, enabling this module alone doesn’t install the CLI into a user or system profile. The VM test bypasses this by invoking the absolute store path.
