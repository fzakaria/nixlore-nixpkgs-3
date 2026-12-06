From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Sun, 06 Dec 2026 21:45:20 +0000
Message-ID: <574920.rc4819015702@nixpkgs.nixlore.dev>
In-Reply-To: <574920.rc4721977738@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.rc4721977738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4819015702
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206214520.2X4OAsZa65xINwtSNNlC6L5KzaFzvppHFEzlNDgpoOY@z>

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -28,23 +39,54 @@ let
> [...]
> +
> +  merge_level =
> +    parent_name: v:
> +    mapAttrs' (child_name: child_value: nameValuePair "${parent_name}_${child_name}" child_value) v;
> +  flatten =
> +    attrs: concatMapAttrs (n: v: if isAttrs v then flatten (merge_level n v) else { ${n} = v; }) attrs;
> +
> +  credentials = filterAttrsRecursive (n: v: isAttrs v || (hasSuffix "File" n && v != null)) {

At least for the other file options this is necessary, I’ll need to find out whether Bulwark does anything else than signing the plugins with it.
