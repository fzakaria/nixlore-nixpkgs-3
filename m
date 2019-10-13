From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 23:14:30 +0000
Message-ID: <71095.rc334302654@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301306@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334302654
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,60 +1,96 @@
> [...]
> +  mkEnablePinentry = f:
> +    let
> +      info = flavorInfo.${f};
> +      inputs = info.buildInputs or [];
> +      flag = flavorInfo.${f}.flag or null;
> +      inputsSatisfied = all (f: ! isNull f) inputs;
> +    in
> +      assert inputsSatisfied;

updated.
