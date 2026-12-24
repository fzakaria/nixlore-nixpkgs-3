From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Thu, 24 Dec 2026 11:01:52 +0000
Message-ID: <600487.rc5045407045@nixpkgs.nixlore.dev>
In-Reply-To: <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r5045407045
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224110152.IMbV2Zo4oOjs7S5S2EGfTlqyHZ6vkbr1Kn7Gf-q6vFM@z>

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -10,7 +10,81 @@ let
> [...]
> +        if lib.hasAttr rename.name settings.global then
> +          {
> +            settings = lib.recursiveUpdate settings (
> +              (lib.setAttrByPath ([ "global" ] ++ rename.value) settings.global.${rename.name})
> +              // {
> +                global.${rename.name} = null;
> +              }
> +            );

```suggestion
            settings = lib.updateManyAttrsByPath [
              {
                path = [ "global" ] ++ rename.value;
                update = _: settings.global.${rename.name};
              }
              {
                path = [
                  "global"
                  rename.name
                ];
                update = _: null;
              }
            ] settings;

```

`recursiveUpdate` followed by `//` doesn't seem to work: if I set `global.allow_registration = true`, it just drops the value.

I think what's going on is that `setAttrsByPath` makes `global.registration.enable = global.allow_registration` and then the `//` makes `global.allow_registration = null`, but since this in a recursive update, the values get merged into null.

[`updateManyAttrsByPath`](https://noogle.dev/f/lib/updateManyAttrsByPath/) does the update one-by-one, so the latter null doesn't make its way into the earlier update.
