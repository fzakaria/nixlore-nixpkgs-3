From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Mon, 14 Oct 2019 02:20:41 +0000
Message-ID: <69175.rc334312833@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc334253341@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc334253341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r334312833
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd = {
> +      services.lokinet = {
> +        description = "lokinet";
> +        after = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = "${pkgs.curl}/bin/curl https://seed.lokinet.org/bootstrap.signed -o ${dataDir}/bootstrap.signed";

I still get this issue when using
```
preStart = ''
  mkdir -p ${escapeShellArg dataDir}/.lokinet
  cd ${escapeShellArg dataDir}
  ln -sf ${configFile} lokinet.ini
  ln -sf ${snappFile} snapp-example.ini
  ${pkgs.curl}/bin/curl https://seed.lokinet.org/bootstrap.signed -o ${dataDir}/bootstrap.signed
'';
```
