From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Wed, 16 Oct 2019 01:50:50 +0000
Message-ID: <69175.rc335247565@nixpkgs.nixlore.dev>
In-Reply-To: <69175.rc334253341@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.rc334253341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r335247565
X-GitHub-Login: aanderse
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

@Chiiruno try:
- `systemd.services.lokinet.environment.HOME = "/var/lib/lokinet";`
- `ExecStart = "${pkgs.lokinet}/bin/lokinet --verbose";` as this appears to provide valuable debugging information
- `$STATE_DIRECTORY/.lokinet` -> `${dataDir}`

I was able to get past the error you showed. You likely need to `sudo rm -rf /var/lib/private/lokinet` and `sudo rm -rf /var/lib/lokinet` first, though.
