From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 24 Apr 2019 09:35:46 +0000
Message-ID: <59211.rc278038049@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r278038049
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,100 @@
> [...]
> +    ${pkgs.mautrix-whatsapp}/bin/mautrix-whatsapp -c $out/config.yaml -g -r $out/registration.yaml
> +  '';
> +
> +in
> +{
> +  options.services.mautrix-whatsapp = {
> +    enable = mkEnableOption {
> +      type = types.bool;

ofborg provides the following error:

```
cannot coerce a set to a string
```

This happens because `mkEnableOption` expects a string what to enable:

``` nix
mkEnableOption "mautrix-whatsapp"
```

The generated option is already false by default and has the type `bool`. If you want to alter the description you can do something like this:

``` nix
mkEnableOption "mautrix-whatsapp" // {
  description = ''
    Description.
  '';
}
```
