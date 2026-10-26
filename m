From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 26 Oct 2026 08:22:34 +0000
Message-ID: <566470.rc4375188587@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4368400602@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4368400602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4375188587
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026082234.G6hTeDJX6G-wurI6cz1A_j-IkSNTWSC2luRsrs5xntg@z>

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

I will keep it like upstream, then. People can do this fairly easily with a small overlay if they would like it otherwise.
