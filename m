From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Mon, 14 Jan 2019 13:20:47 +0000
Message-ID: <53843.rc247488459@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r247488459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -263,11 +268,24 @@ in
> [...]
> +      sessionPackages = mkOption {
> +        type = with types; listOf (package // {
> +          description = "package with provided sessions";
> +          check = p: assertMsg
> +            (package.check p && p ? passthru.providedSessions
> +            && p.providedSessions != [] && all isString p.providedSessions)
> +            ''
> +              Package, '${p.name}', didn't specificy any session names, as strings, in

Perhaps the message should only be asserted to the three last conjuncts – if `package.check p` fails, there might not be `p.name`.
