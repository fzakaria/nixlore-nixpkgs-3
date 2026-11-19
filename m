From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Thu, 19 Nov 2026 15:47:19 +0000
Message-ID: <566470.rc4631181463@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4631181463
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119154719.4UC4qhcFMUyUcDZ0O3DUKbQQOniHnXnrVgAUJ_5caec@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,92 @@
> [...]
> +      serviceConfig = {
> +        WorkingDirectory = "~";
> +        ExecStart = "${lib.getExe' cfg.package "t3"} serve --host ${utils.escapeSystemdExecArg cfg.host} --port ${toString cfg.port}";
> +        KillMode = "mixed";
> +        OOMPolicy = "continue";
> +        Restart = "always";
> +        RestartSec = 5;
> +      };

match upstream resource weights

```suggestion
      serviceConfig = {
        WorkingDirectory = "~";
        ExecStart = "${lib.getExe' cfg.package "t3"} serve --host ${utils.escapeSystemdExecArg cfg.host} --port ${toString cfg.port}";
        KillMode = "mixed";
        OOMPolicy = "continue";
        # Keep the server responsive when agent scopes compete for CPU or disk.
        CPUWeight = 1000;
        IOWeight = 1000;
        Restart = "always";
        RestartSec = 5;
      };
```
