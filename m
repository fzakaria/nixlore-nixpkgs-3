From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Sat, 23 Nov 2019 15:49:19 +0000
Message-ID: <73968.rc349877718@nixpkgs.nixlore.dev>
In-Reply-To: <73968.patch.f83a83f964a9@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev> <73968.patch.f83a83f964a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#discussion_r349877718
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -54,6 +220,24 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> +    systemd.services.upower.environment.UPOWER_CONF_FILE_NAME = pkgs.writeTextFile {
> +    name = "UPower.conf";
> +    text = ''
> +      [UPower]

How about using `lib.generators.toINI`? You can keep the options separately for documentation:

```
text = generators.toINI {} {
  EnableWattsUpPro = cfg.enableWattsUpPro;
  # ...
};
```

`toINI` has sensible defaults, e.g. converting booleans to proper `"true"` and `"false"` strings.
