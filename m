From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.24.0, nixos/bulwark: update & improve module, add themes support, bulwark-plugins: add missing plugins from extension store, update
Date: Fri, 27 Nov 2026 17:25:27 +0000
Message-ID: <574920.rc4722149817@nixpkgs.nixlore.dev>
In-Reply-To: <574920.rc4721977738@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.rc4721977738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4722149817
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127172527.JWgcpmgNG9ITL7khnZTrNMlubDg4XZRvXWaoYvClErg@z>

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

```
            type = coercedTo path toString str;
```

would be another option if you want to have it in the "type system".
