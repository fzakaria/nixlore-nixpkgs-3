From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 16:56:58 +0000
Message-ID: <574920.rc4721929052@nixpkgs.nixlore.dev>
In-Reply-To: <574920.patch.fd241b2429c0@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.patch.fd241b2429c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4721929052
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127165658.pX8tqv59VOgp2twk5zm8ZC6lw4L2a2ZAkuIbE-Kx2co@z>

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -28,23 +39,54 @@ let
> [...]
> +    parent_name: v:
> +    mapAttrs' (child_name: child_value: nameValuePair "${parent_name}_${child_name}" child_value) v;
> +  flatten =
> +    attrs: concatMapAttrs (n: v: if isAttrs v then flatten (merge_level n v) else { ${n} = v; }) attrs;
> +
> +  credentials = filterAttrsRecursive (n: v: isAttrs v || (hasSuffix "File" n && v != null)) {
> +    settings =
> +      removeAttrs

This entirte sections seems to be duplicated in this file at least once. Perhaps worth either having that as a conversion function of the settings type or have it done once in this let binding at the top.
