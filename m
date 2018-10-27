From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 21:09:37 +0000
Message-ID: <49270.rc228726638@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.56e925efc9d2@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.56e925efc9d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r228726638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,13 +1,41 @@
> [...]
> +    let
> +      info = flavourInfo.${f};
> +      inputs = info.buildInputs or [];
> +      flag = flavourInfo.${f}.flag or null;
> +      inputsSatifsfied = inputs == [] || all (f: !(isNull f)) inputs;
> +    in
> +      optionalString (flag != null)
> +        (mkEnable (elem f flavours && inputsSatifsfied) ("pinentry-" + flag));

```suggestion
        (mkEnable (elem f flavours && inputsSatisfied) ("pinentry-" + flag));
```
