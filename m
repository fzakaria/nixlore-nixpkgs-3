From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Tue, 27 Oct 2026 07:22:19 +0000
Message-ID: <566470.rc4386050051@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4368400602@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4368400602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4386050051
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027072219.t7MzzuO4l8LqudLCD-NN1J-FYvsGT2Q5RZAd2Wi-xKw@z>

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

It now runs as a user regular unit like upstream's `t3 service install` (`ConditionUser = cfg.user`, `WantedBy=default.target`), with linger enabled for `cfg.user`, sch that `XDG_RUNTIME_DIR` and the user manager come from systemd. The VM test waits for `user@1000.service` before any login, then starts a codex thread with `t3 thread start`. It checks that the server logs "Agent scopes are on" and that the `codex app-server` process runs in its own `t3code-codex-*.scope`. Terminals use the same `AgentScope.wrap` path but can only be opened over the WebSocket API, so the test uses a provider launch instead. Hope that suffice.
