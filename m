From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Fri, 27 Nov 2026 17:03:01 +0000
Message-ID: <574920.rc4721977738@nixpkgs.nixlore.dev>
In-Reply-To: <574920.patch.77b863a17eb4@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev> <574920.patch.77b863a17eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#discussion_r4721977738
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127170301.qxTo20I7jh_0mPmaGi3qBwzRPA6Dy6rorysJ_shJXlA@z>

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

This filter here is causing your inifinite recursion issue with the `signingKeyFile`. 

If you filter out derivations it doesn't recurse anymore:

```shell
nix-repl> :p lib.filterAttrsRecursive (n: v: (lib.isAttrs v && !lib.isDerivation v)  || (lib.hasSuffix "File" n && v != null)) { settings = systemEval.config.services.bulwark.settings; } 
{
  settings = {
    branding = { };
    domainBranding = «repeated»;
    jmapServers = «repeated»;
    oauth = «error: The option `services.bulwark.settings.oauth.clientId' was accessed but has no value defined. Try setting the option.»;
    pluginSigningKeyFile = {
      drvAttrs = {
        passAsFile = [ "buildCommand" ];
      };
      meta = {
        identifiers = {
          cpeParts = «repeated»;
          purlParts = «repeated»;
          v1 = {
            cpeParts = «repeated»;
          };
        };
        problems = «repeated»;
      };
      passAsFile = [ "buildCommand" ];
      passthru = «repeated»;
    };
  };
}
```

But as you can see it doesn't do what is expected. It spits out the attributes attached to the derivation instead.

Perhaps that option shouldn't be in `settings`. As far as I understand that keyfile doesn't have to be exposed to the application?
