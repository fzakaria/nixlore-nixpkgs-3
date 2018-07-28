From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Sat, 28 Jul 2018 02:56:54 +0000
Message-ID: <44134.rc205930622@nixpkgs.nixlore.dev>
In-Reply-To: <44134.r141305071@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.r141305071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r205930622
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,92 @@
> [...]
> +          ${optionalString (cfg.affinity != null) "--affinity ${cfg.affinity}"} \
> +          ${optionalString (cfg.bind != null) "--bind ${cfg.bind}"} \
> +          ${optionalString (cfg.rsaPrivateKey != null) "--rsa-private-key-path ${cfg.rsaPrivateKey}"} \
> +          ${optionalString (cfg.authorizedUsersFile != null) "--authorized-users-path ${cfg.authorizedUsersFile}"} \
> +          ${optionalString cfg.verbose "--verbose"} \
> +          ${optionalString cfg.debug "--debug"} \
> +          ${optionalString cfg.forceFlush "--forceflush"} \
> +          ${toString cfg.extraFlags}

Use `lib.escapeShellArgs cfg.extraFlags` here, which handles escaping correctly.
