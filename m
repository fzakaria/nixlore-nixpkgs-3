From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 17:06:23 +0000
Message-ID: <80931.rc384005585@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383989798@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383989798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r384005585
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cache-size ${toString cfg.cacheSize}
> +    ${cfg.servers}
> +    ${cfg.extraConfig}
> +  '';
> +in {
> +  options.services.smartdns = {
> +    enable = mkEnableOption "SmartDNS DNS server";
> +    servers = mkOption {

How does it differ from doing

```nix
extraConfig = ''
  # DNS servers
  server-tls foo
  server-tcp bar

  # rest of config
'';
```

?

I usually find having multiple ways of doing the same thing without a clear explanation of the differences confusing.
