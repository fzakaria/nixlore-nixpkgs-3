From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Mon, 01 Jul 2019 13:18:40 +0000
Message-ID: <63821.rc299037657@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r299037657
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -88,6 +90,21 @@ in
> [...]
> +        '';
> +      };
> +
> +      package  = mkOption  {
> +        type = types.package;
> +        description = "Which NTP Package to use.";
> +        example = literalExample "pkgs.ntpsec";
> +        default = pkgs.ntp;

```suggestion
        default = pkgs.ntp;
        defaultText = "pkgs.ntp";
```
