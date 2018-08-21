From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.4 -> 0.7
Date: Tue, 21 Aug 2018 07:37:35 +0000
Message-ID: <44890.rc211505823@nixpkgs.nixlore.dev>
In-Reply-To: <44890.rc209558689@nixpkgs.nixlore.dev>
References: <44890@nixpkgs.nixlore.dev> <44890.rc209558689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44890#discussion_r211505823
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -26,7 +26,21 @@ in {
> [...]
> +      serviceConfig = {
> +        Type = "dbus";
> +        BusName = "net.connman.iwd";
> +        ExecStart = "${pkgs.iwd}/libexec/iwd";
> +      };
> +    };
> +
> +    systemd.services."net-connman-iwd" = {

Should we use `iwd.service` from the package too?
