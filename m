From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 16:42:19 +0000
Message-ID: <80931.rc383989859@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383989859
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,48 @@
> [...]
> +      default = 53;
> +      description = "DNS listening port number. Default port 53.";
> +    };
> +    extraConfig = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description =
> +        "Any extra config that will be appended in configuration file";

```suggestion
      description = ''
        Any extra parameters that will be appended to configuration file, see the <link xlink:href="https://github.com/pymumu/smartdns/blob/master/ReadMe_en.md#configuration-parameter">smartdns README</link> for details.
      '';
```
