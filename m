From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:16:22 +0000
Message-ID: <80931.rc383943503@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383943503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ pkgs.smartdns ];
> +    environment.etc."smartdns/smartdns.conf".source = confFile;
> +    environment.etc."default/smartdns" = {
> +      mode = "0644";
> +      text = fileContents
> +        "${pkgs.smartdns}/etc/default/smartdns";

```suggestion
      source = "${pkgs.smartdns}/etc/default/smartdns";
```

Using `lib.fileContents` on a path within package in NixOS module will necessitate the package to be built for the module evaluation to finish. This would be a huge eval bottleneck.
