From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Mon, 02 Jan 2017 17:59:08 +0000
Message-ID: <21566.rc94336930@nixpkgs.nixlore.dev>
In-Reply-To: <21566.patch.cb9195b7bcde@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev> <21566.patch.cb9195b7bcde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#discussion_r94336930
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -910,6 +910,13 @@ in
>          domainname "${cfg.domain}"
>        '';
>  
> +    # static hostname configuration needed for hostnamectl and the
> +    # org.freedesktop.hostname1 dbus service (both provided by systemd)
> +    environment.etc."hostname" = mkIf (cfg.hostName != "")
> +      {
> +        text = cfg.hostName;

It would be nice to have a trailing newline in this file.

```bash
$ cat /etc/hostname
turingmachine$
```

```
text = "${cfg.hostname}\n";
```

This would be consistent with hostnamectl's behavior.
