From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 20:41:51 +0000
Message-ID: <86940.rc420393009@nixpkgs.nixlore.dev>
In-Reply-To: <86940.rc420374190@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.rc420374190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420393009
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -138,6 +138,10 @@ in
>  
>      users.users.resolved.group = "systemd-resolve";
>  
> +    # add resolve to nss hosts database if enabled and nscd enabled
> +    # system.nssModules is configured in nixos/modules/system/boot/systemd.nix

`dns` is still added with `(mkAfter [ "dns" ])` - try `nix-build nixos/tests/networking.nix --arg networkd true -A dhcpOneIf.driver && result/bin/nixos-run-vms` and `cat /etc/nsswitch.conf` on the client:

```
cat /etc/nsswitch.conf | grep hosts
hosts:    files mymachines resolve [!UNAVAIL=return] dns myhostname
```
