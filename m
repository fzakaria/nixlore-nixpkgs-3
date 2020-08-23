From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 18:01:08 +0000
Message-ID: <49413.rc475247698@nixpkgs.nixlore.dev>
In-Reply-To: <49413.r473030754@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.r473030754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475247698
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,335 @@
> [...]
> +          Basic auth password for EPGStation. The password doesn't need to be
> +          set if either basic auth is disabled or
> +          <option>basicAuth.passwordFile</option> has been set.
> +
> +          <warning>
> +            <para>
> +              This stores the plaintext password in the world-readable Nix
> +              store.  Consider using <option>basicAuth.passwordFile</option>

How about just not providing such a `password` option. Users can still explicitly put the password in the store with `passwordFile = pkgs.writeText "pw" "..."`. Same for the other password option
