From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Tue, 28 Jan 2020 03:45:37 +0000
Message-ID: <78583.rc371597550@nixpkgs.nixlore.dev>
In-Reply-To: <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371597550
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -34,6 +34,13 @@ with lib;
> [...]
>        libinput and synaptics.
>      '')
> +    (mkRemovedOptionModule [ "services.xserver.displayManager.auto" ] ''
> +      The services.xserver.displayManager.auto module has been removed
> +      because it was only intended for use in internal NixOS tests, and gave the
> +      false impression of it being a special display-manager when it's actually
> +      LightDM. Please use the services.xserver.displayManager.lightdm.autoLogin options
> +      instead, or any other display-manager in NixOS as they all support auto-login.

```suggestion
      instead, or any other display manager in NixOS as they all support auto-login.
```
