From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 26 Oct 2026 08:41:18 +0000
Message-ID: <566470.rc4375346137@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4368400602@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4368400602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4375346137
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026084118.a3dAT-x0cBZOkKvMODElr8mXtbNVqvYiU9thXxKMRj0@z>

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

That’s fine regarding the filter. Could we still make `cfg.package` available in PATH and document pairing as the configured user, with the test exercising that command? That remains useful once the startup token expires.
