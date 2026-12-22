From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:12:19 +0000
Message-ID: <603760.rc5022542469@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022542469
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
> @@ -5,19 +5,37 @@
>    ...
>  }:
>  
> +let
> +  credentialName = dest: "nixos-initrd-${lib.hashString "sha256" dest}";
> +  archivePath = dest: "/.initrd-secrets/${lib.removePrefix "/" dest}";

Let's use another path, e.g. `/.initrd-credentials/` so that people can notice at a glance whether this is legacy or new generation.
