From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: allow specifying multiple entrypoints in custom-lovelace-modules; home-assistant-custom-lovelace-modules.flightradar24: set all 3 entrypoints
Date: Sun, 20 Dec 2026 22:31:27 +0000
Message-ID: <604952.rc4995347332@nixpkgs.nixlore.dev>
In-Reply-To: <604952.patch.ecb81e98fbc2@nixpkgs.nixlore.dev>
References: <604952@nixpkgs.nixlore.dev> <604952.patch.ecb81e98fbc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604952#discussion_r4995347332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220223127.sas8w4764G9-v50vNQj0M9KxgQuF04CJoUH3CACrl_o@z>

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -143,10 +143,24 @@ let
> [...]
> +        ++ (
> +          # The pname fallback only makes sense when there is only a single entrypoint
> +          if card ? entrypoints then
> +            map (e: mkCard e card.version) card.entrypoints
> +          else
> +            [ (mkCard (card.entrypoint or (card.pname + ".js")) card.version) ]
> +        )
> +      ) [ ] cfg.customLovelaceModules;

```suggestion
    let
      mkResource = entrypoint: version: {
        url = "/local/nixos-lovelace-modules/${entrypoint}?${version}";
        type = "module";
      };
    in
    lib.concatMap (card:
      map (entrypoint: mkResource entrypoint card.version)
        (lib.toList (card.entrypoint or (card.pname + ".js")))
    ) cfg.customLovelaceModules;
```
