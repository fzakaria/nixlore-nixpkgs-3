From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Mon, 14 Dec 2026 07:13:38 +0000
Message-ID: <579553.rc4909451570@nixpkgs.nixlore.dev>
In-Reply-To: <579553.rc4515106454@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev> <579553.rc4515106454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553#discussion_r4909451570
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -99,6 +99,23 @@ in
> [...]
> +      # ntfy needs CAP_NET_BIND_SERVICE only to listen on a port below 1024.
> +      # Keep it for an address whose port doesn't parse.
> +      listenAddresses = lib.filter (address: address != null && address != "") (
> +        map (name: cfg.settings.${name} or null) [
> +          "listen-http"
> +          "listen-https"
> +          "smtp-server-listen"
> +        ]

Unset SMTP settings were already skipped by the filter, so I left this out; see my reply on the other thread for what changed instead.
