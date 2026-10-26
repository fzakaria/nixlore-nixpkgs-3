From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 26 Oct 2026 07:42:35 +0000
Message-ID: <566470.rc4374935074@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4368400602@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4368400602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4374935074
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026074235.6rNJ61R3N2S7hlFikLHn_w4_2-cSE1yBDqnP0nREtVs@z>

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

The more I think about this guardrail, the more I feel like removing it. The token is only functional for 5 minutes. Do you think its fair to remove this guardrail as t3code themselves have nothing like this, so imposing further restrictions seems unnecessary?
