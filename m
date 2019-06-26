From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:06:42 +0000
Message-ID: <63821.rc297866971@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297866971
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -123,8 +148,13 @@ in
> [...]
> +        unitConfig = {
> +            ConditionCapability = "CAP_SYS_TIME";
> +            Conflicts = "systemd-timesyncd.service";
> +        };
> +
>          serviceConfig = {
> -          ExecStart = "@${ntp}/bin/ntpd ntpd -g ${ntpFlags}";
> +          ExecStart = "@${config.services.ntp.package}/bin/ntpd ntpd -g ${ntpFlags}";

```suggestion
          ExecStart = "@${cfg.package}/bin/ntpd ntpd -g ${ntpFlags}";
```
