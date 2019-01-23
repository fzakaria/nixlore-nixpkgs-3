From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Wed, 23 Jan 2019 23:05:32 +0000
Message-ID: <49270.rc250408336@nixpkgs.nixlore.dev>
In-Reply-To: <49270.rc228726636@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.rc228726636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r250408336
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,13 +1,41 @@
> [...]
>    mkWith = mkFlag "with" "without";
> +
> +  mkEnablePinentry = f:
> +    let
> +      info = flavourInfo.${f};
> +      inputs = info.buildInputs or [];
> +      flag = flavourInfo.${f}.flag or null;
> +      inputsSatifsfied = inputs == [] || all (f: !(isNull f)) inputs;

And `!(isNull f) == ! isNull f`
