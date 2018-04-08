From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-reporter: init at 2.0.1
Date: Sun, 08 Apr 2018 14:10:31 +0000
Message-ID: <38514.rc179949019@nixpkgs.nixlore.dev>
In-Reply-To: <38514.patch.5b30cd77db41@nixpkgs.nixlore.dev>
References: <38514@nixpkgs.nixlore.dev> <38514.patch.5b30cd77db41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38514#discussion_r179949019
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-reporter.nix b/nixos/modules/services/monitoring/grafana-reporter.nix
> @@ -0,0 +1,62 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.grafana_reporter = {
> +      description = "Grafana Reporter Service Daemon";
> +      wantedBy = ["multi-user.target"];
> +      after = ["networking.target"];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.grafana_reporter.bin}/bin/grafana-reporter -proto ${cfg.grafana.protocol}:// -ip ${cfg.grafana.addr}:${toString cfg.grafana.port} -port :${toString cfg.port} -templates ${cfg.templateDir}";

I occasionally like to do
```nix
{
  ExecStart = let args = concatStringsSep [
    "-proto ..."
    ...
  ]; in "grafana-reporter ${args}";
}
```
To make the line shorter.
