From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Thu, 13 Jun 2019 21:30:21 +0000
Message-ID: <62113.rc293584896@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r293584896
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,102 @@
> [...]
> +      wants = [ "network.target"];
> +      wantedBy = [ "multi-user.target"];
> +      serviceConfig = {
> +        Type="simple";
> +        PIDFile="/run/pixiecore.pid";
> +        DynamicUser="yes";
> +        AmbientCapabilities = "cap_net_bind_service";
> +        ExecStart  = "${pkgs.pixiecore}/bin/pixiecore boot ${cfg.kernel} ${cfg.initrd} ${optionalString (cfg.cmdLine != "") "--cmdline=\\\'${cfg.cmdLine}\\\'"} ${optionalString cfg.debug "--debug"} ${optionalString cfg.logTimestamps "--log-timestamps"} ${optionalString cfg.dhcpNoBind "--dhcp-no-bind"} ${optionalString (cfg.listen != "") "--listen-addr ${cfg.listen}"} ${optionalString (cfg.port != 0) "--port ${toString cfg.port}"} ${optionalString (cfg.statusPort!= 0) "--status-port ${toString cfg.statusPort}"}";

```suggestion
        ExecStart  = "${pkgs.pixiecore}/bin/pixiecore boot ${cfg.kernel} ${cfg.initrd} --cmdline='${cfg.cmdLine}' ${optionalString cfg.debug "--debug"} ${optionalString cfg.logTimestamps "--log-timestamps"} ${optionalString cfg.dhcpNoBind "--dhcp-no-bind"} --listen-addr '${cfg.listen}' --port ${toString cfg.port} --status-port ${toString cfg.statusPort}";
```

Unless `--cmdline ""` is different from no `--cmdline` argument. (Also note that as currently written I think you have one too many escapes here, which would not get triggered when staying at the default `--cmdline` though)

Similarly, `cfg.listen` already defaults to `0.0.0.0`, so it can just always be passed. And same for `cfg.port`/`statusPort`, as they're already set to the `pixiecore` default, they can just be always passed. (not sure whether there's necessarily a status port, though? in which case it should be of type `nullOr port` and not be passed when `null` -- not when `0`).

Sure it's hardcoding the defaults of `pixiecore` into the module, but it sounds better to me to just have the whole thing simpler.

Oh, and it's a really long line even with the suggested changes, so you may want to break it over multiple lines -- for instance by closing the NixOS string and opening it again.
