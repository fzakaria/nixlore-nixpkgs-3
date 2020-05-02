From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: use global proxy config in systemd-importd
Date: Sat, 02 May 2020 12:45:44 +0000
Message-ID: <75487.rc418954736@nixpkgs.nixlore.dev>
In-Reply-To: <75487.rc418096016@nixpkgs.nixlore.dev>
References: <75487@nixpkgs.nixlore.dev> <75487.rc418096016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75487#discussion_r418954736
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -990,6 +992,7 @@ in
>      systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
>      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
>      systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.mount" ];
> +    systemd.services.systemd-importd.environment = proxy_env;

I'm afraid I won't be able to test this PR any more properly I've switched to a non-systemd based Linux distribution (still using Nix for some packages though ;). I could certainly add the setting for `systemd-resolved` as well and add a comment + newline. Do you know if `systemd-resolved` has support for HTTP proxies? Never tried DNS over TLS/HTTPS with `systemd-resolved`.
