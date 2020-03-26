From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 10:08:26 +0000
Message-ID: <83406.rc398452784@nixpkgs.nixlore.dev>
In-Reply-To: <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.patch.a98b99d22bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398452784
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,120 @@
> [...]
> +        Restart = "always";
> +        AmbientCapabilities = "cap_net_bind_service";
> +        ExecStart = 
> +          let
> +            argString = if cfg.mode == "boot" then "boot ${cfg.kernel} ${cfg.initrd} --cmdline='${cfg.cmdLine}'"
> +            else "api ${cfg.apiServer}";
> +          in
> +            "${pkgs.pixiecore}/bin/pixiecore ${argString} ${optionalString cfg.debug "--debug"} ${optionalString cfg.dhcpNoBind "--dhcp-no-bind"} --listen-addr '${cfg.listen}' --port ${toString cfg.port} --status-port ${toString cfg.statusPort} ${escapeShellArgs cfg.extraArguments}";

```suggestion
            ''
              ${pkgs.pixiecore}/bin/pixiecore \
                ${argString} \
                ${optionalString cfg.debug "--debug"} \
                ${optionalString cfg.dhcpNoBind "--dhcp-no-bind"} \
                --listen-addr ${lib.escapeShellArg cfg.listen} \
                --port ${toString cfg.port} \
                --status-port ${toString cfg.statusPort} \
                ${escapeShellArgs cfg.extraArguments}
              '';
```
