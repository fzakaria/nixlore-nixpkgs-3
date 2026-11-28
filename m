From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Improve meta.position accuracy
Date: Sat, 28 Nov 2026 13:26:34 +0000
Message-ID: <594068.rc4727192425@nixpkgs.nixlore.dev>
In-Reply-To: <594068.patch.7d6401061387@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.patch.7d6401061387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4727192425
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128132634.F8xCa0bSF3f3HNI64abjvQdiHqEXpJCpXE-tSWcnLbw@z>

> diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
> @@ -70,6 +70,7 @@ let
>              meta = {
>                license = lib.licenses.${license};
>              }
> +            // (args.meta or { })

Every WordPress package loses its license because the `meta` defined here is later overridden on line 94. You should add `"meta"` on line 98.
