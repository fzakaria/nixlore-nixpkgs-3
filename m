From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 23:46:17 +0000
Message-ID: <71095.rc334304165@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301306@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334304165
X-GitHub-Login: jtojnar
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

Actually, `dep ? null` is quite common idiom in nixpkgs. I do not know why we keep cargo culting it even when there are `enableDep` arguments.
