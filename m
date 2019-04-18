From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Thu, 18 Apr 2019 00:05:34 +0000
Message-ID: <59731.rc276477397@nixpkgs.nixlore.dev>
In-Reply-To: <59731.rc276444983@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev> <59731.rc276444983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#discussion_r276477397
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -149,13 +138,18 @@ in {
> [...]
>            done
>          fi
>        '';
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.logsDir} 0750 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.spoolDir} 0750 ${cfg.user} ${cfg.group} -"

I am? Neither the examples in the manual, e.g. 
```
# /usr/lib/tmpfiles.d/abrt.conf
d /var/tmp/abrt 0755 abrt abrt -
```
nor the examples in nixpkgs, e.g. [iwd](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/iwd.nix#L28) have it.
