From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: wait for udev to settle before starting networkd
Date: Mon, 23 Apr 2018 09:41:32 +0000
Message-ID: <39340.rc183332451@nixpkgs.nixlore.dev>
In-Reply-To: <39340.patch.236703f9f3ac@nixpkgs.nixlore.dev>
References: <39340@nixpkgs.nixlore.dev> <39340.patch.236703f9f3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39340#discussion_r183332451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -712,6 +712,9 @@ in
>      systemd.services.systemd-networkd = {
>        wantedBy = [ "multi-user.target" ];
>        restartTriggers = map (f: f.source) (unitFiles);
> +      # prevent race condition with interface renaming (#39069)
> +      requires = [ "systemd-udev-settle.service" ];
> +      after = [ "systemd-udev-settle.service" ];

Personally I have:

```
systemd.services.systemd-udev-settle.serviceConfig.ExecStart = ["" "${pkgs.coreutils}/bin/true"];
```

in my configuration because `systemd-udev-settle` timeouts on my machine sometimes.
That's why I would be glad if we could get rid of that service sometimes.
