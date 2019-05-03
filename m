From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/deepin: use only one module for deepin services
Date: Fri, 03 May 2019 03:22:16 +0000
Message-ID: <59943.rc280655725@nixpkgs.nixlore.dev>
In-Reply-To: <59943.rc278122399@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev> <59943.rc278122399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943#discussion_r280655725
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
> @@ -0,0 +1,101 @@
> [...]
> +      users.users.deepin-daemon = {
> +        description = "Deepin daemon user";
> +        group = "deepin-daemon";
> +        isSystemUser = true;
> +      };
> +
> +      security.pam.services.deepin-auth-keyboard.text = ''
> +        # original at ${pkgs.deepin.dde-daemon}/etc/pam.d/deepin-auth-keyboard

I'm also not familiar with pam. The file path has already been fixed. What else would have to be adapted in the config at `share/pam-configs/deepin-auth`?

```
Name: Deepin authentication
Default: yes
Priority: 500
Conflicts:
Auth-Type: Primary
Auth:
	[success=end default=ignore]	pam_exec.so quiet seteuid expose_authtok /nix/store/nank2x64fl43x1vkzik3xq6ck0b35hbn-dde-daemon-3.24.1/lib/deepin-daemon/dde-authority-pam
```
