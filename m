From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 13:15:59 +0000
Message-ID: <80931.rc391612104@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc390603821@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc390603821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391612104
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,62 @@
> [...]
> +    bindPort = mkOption {
> +      type = types.int;
> +      default = 53;
> +      description = "DNS listening port number.";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.lines;

@Infinisil Well, I agree that using universal `settings` would be a good idea. But for the [configuration parameters](https://github.com/pymumu/smartdns/blob/master/ReadMe_en.md#configuration-parameter) here, I have no idea about how would this be represented in a Nix set. The format here is very CLI-args-like but not key-value pair like.

For example, `bind :53 -no-rule -group example` could be possible, which means `bind = 53;` is not enough to represent.

So if I need to write it in this manner, it would be quite possible that I need to write the whole generator by myself.
