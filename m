From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:28:45 +0000
Message-ID: <49413.rc475196017@nixpkgs.nixlore.dev>
In-Reply-To: <49413.r472995375@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.r472995375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475196017
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,318 @@
> [...]
> +        default = "INSECURE_GO_CHECK_CONFIGURATION_NIX";
> +        example = "password";
> +        description = ''
> +          Basic auth password for EPGStation. The password doesn't need to be
> +          set if either basic auth is disabled or
> +          <option>basicAuth.passwordFile</option> has been set.
> +
> +          Warning: This stores the plaintext password in the world-readable Nix

I'm not too familiar with nixos modules, but should this maybe use the same `<warning>` tag you used in the previous option?
