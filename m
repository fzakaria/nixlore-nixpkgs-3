From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:04:51 +0000
Message-ID: <63821.rc297866316@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297866316
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -88,6 +91,21 @@ in
> [...]
> +          <literal>ntp.conf</literal>
> +        '';
> +      };
> +
> +      package  = mkOption  {
> +        type = types.package;
> +        description = "Which NTP Package to use.";
> +        example = literalExample ''pkgs.ntpsec'';

Nitpick: You don't need the double-single-quotes for a single line.
```suggestion
        example = literalExample "pkgs.ntpsec";
```
