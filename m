From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 06:32:37 +0000
Message-ID: <48637.rc248552193@nixpkgs.nixlore.dev>
In-Reply-To: <48637.patch.4fbecf4728f1@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.patch.4fbecf4728f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248552193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/tumbler.nix b/nixos/modules/services/desktops/tumbler.nix
> @@ -0,0 +1,50 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      tumbler
> +    ];
> +
> +    services.dbus.packages = [
> +      tumbler

```suggestion
      cfg.package
```
