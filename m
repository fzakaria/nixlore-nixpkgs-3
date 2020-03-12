From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Thu, 12 Mar 2020 09:45:15 +0000
Message-ID: <82379.rc391503149@nixpkgs.nixlore.dev>
In-Reply-To: <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev> <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379#discussion_r391503149
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -91,6 +101,22 @@ in {
> [...]
> +      # Set this to null so we don't have to check for this key existing below
> +      KeyTable = mkOptionDefault null;
> +
> +      # TODO: Maybe use mkIfNotDefault from https://github.com/NixOS/nixpkgs/pull/75584
> +      Socket = mkDefault cfg.socket;
> +      # These settings wouldn't have any effect when KeyTable is set
> +      Domain = mkIf (cfg.settings.KeyTable == null) (mkDefault cfg.domains);
> +      Selector = mkIf (cfg.settings.KeyTable == null) (mkDefault cfg.selector);

As someone unfamiliar with running this service would it make sense to document these options are only applied if `KeyTable` is set, or does the man file (which I have not read) make it clear enough?
