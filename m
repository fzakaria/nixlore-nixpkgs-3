From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Sat, 27 Oct 2018 15:45:01 +0000
Message-ID: <49228.rc228717203@nixpkgs.nixlore.dev>
In-Reply-To: <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.patch.0483ce0eeeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228717203
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +      interval = mkOption {
> +        type = types.str;
> +        default = "1h";
> +        description = "How often to check the feeds, in systemd interval format";
> +      };
> +
> +      configuration = mkOption {

You could use https://github.com/NixOS/nixpkgs/blob/master/lib/generators.nix and take an attrset instead.
