From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 29 Dec 2026 11:47:36 +0000
Message-ID: <603760.rc5085372914@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5085372914
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
> @@ -5,19 +5,37 @@
> [...]
> +            source = if source == null then dest else source;
> +          }
> +        ) config.boot.initrd.credentials.creds)
> +      else
> +        (lib.mapAttrs' (
> +          dest: source:
> +          lib.nameValuePair "/.initrd-secrets/${dest}" { source = if source == null then dest else source; }
> +        ) config.boot.initrd.secrets)

Why is this `if ... else ...`? As long as both are supported, shouldn't they both work simultaneously?
