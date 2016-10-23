From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnstat: add option to start vnstatd
Date: Sun, 23 Oct 2016 20:28:36 +0000
Message-ID: <19809.rc84603884@nixpkgs.nixlore.dev>
In-Reply-To: <19809.rc84600632@nixpkgs.nixlore.dev>
References: <19809@nixpkgs.nixlore.dev> <19809.rc84600632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19809#discussion_r84603884
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.vnstat = {
> +      description = "vnStat network traffic monitor";
> +      path = [ pkgs.coreutils ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.ExecStart = "${pkgs.vnstat}/bin/vnstatd -n";
> +      serviceConfig.ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

systemd supports lots of mechanisms for isolating services. For example, you can do

``` nix
let # for syntax highlighting only
serviceConfig = {
  ProtectHome = true;
  PrivateDevices = true;
  PrivateTmp = true;
}
```

to have the service run with an empty /home, a minimal /dev and a private /tmp. See `systemd.exec(5)` and `systemd.resource-control(5)` for details. As long as the service is running with full privileges, these directives mainly serve to reduce the risk of accidental data loss/information leaking, so it'd be better if it also ran under an unprivileged account.
