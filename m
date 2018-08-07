From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 18:27:58 +0000
Message-ID: <44556.rc208337805@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208337805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,200 @@
> [...]
> +  catDirsRecursive = set:
> +  uniqueDirs
> +    (mapAttrsToList
> +      (n: v:
> +          if isAttrs v then
> +            collect isString (filterAttrsRecursive (n: v: isAttrs v || n == "path") v)
> +          else
> +            v)

Couple things: `n` isn't used -> `concatMap/map` instead. More descriptive name instead of `v` (can be confusing with later `v`). Named this variable properly, and removed the flexibility of `set` and using `cfg.specs` always instead, that's all we need. I don't think using `unique` is worth it, it's an expensive operation (O(n^2)) and mkdir handles duplicates just fine. And some more things. All in all I think it should look like this:

```nix
specPaths = map dirOf (concatMap (spec:
  if isAttrs spec then
    collect isString (filterAttrsRecursive (n: v: isAttrs v || n == "path") spec)
  else
    [ spec ]
) (attrValues cfg.specs)));

preStart = ''
  ${concatStringsSep " \\\n" (["mkdir -p"] ++ map escapeShellArg specPaths)}
  ...
''
```
