From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard-nox: init at 0.7.4
Date: Thu, 20 Jun 2019 11:52:20 +0000
Message-ID: <63539.rc295769785@nixpkgs.nixlore.dev>
In-Reply-To: <63539.patch.f2ea45461767@nixpkgs.nixlore.dev>
References: <63539@nixpkgs.nixlore.dev> <63539.patch.f2ea45461767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63539#discussion_r295769785
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -39,6 +39,16 @@ in {
> [...]
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.usbguard;
> +        defaultText = "pkgs.usbguard";
> +        description = ''
> +          The usbguard package to use. If you do not need the Qt GUI, use
> +          `pkgs.usbguard-nox` to save disk space.

```suggestion
          <literal>pkgs.usbguard-nox</literal> to save disk space.
```
