From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 13:55:50 +0000
Message-ID: <49228.rc228934226@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766817@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228934226
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +            url = mkOption {
> +              type = types.str;
> +              description = "The URL at which to fetch the feed.";
> +            };
> +
> +            to = mkOption {
> +              type = with types; nullOr str;
> +              default = null;

I think [lines 11-12](https://github.com/NixOS/nixpkgs/blob/829c58e2dec794347bac63faabf6f3f8819dcf17/nixos/modules/services/mail/rss2email.nix#L11-L12) correctly set `url` from `feed` and add the `to` field iff. `cfg.to` is not `null`, thanks to the `optionalAttrs` (and testing validates this, if I'm not mistaken on the testing process).

I guess you confused with [line 9](https://github.com/NixOS/nixpkgs/blob/829c58e2dec794347bac63faabf6f3f8819dcf17/nixos/modules/services/mail/rss2email.nix#L9), where I did set `to` unconditionally, but in the `[DEFAULT]` block?
