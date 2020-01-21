From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing.nix: Sandbox the systemd service.
Date: Tue, 21 Jan 2020 19:54:42 +0000
Message-ID: <78134.rc369210897@nixpkgs.nixlore.dev>
In-Reply-To: <78134.patch.ff8f2928eedd@nixpkgs.nixlore.dev>
References: <78134@nixpkgs.nixlore.dev> <78134.patch.ff8f2928eedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78134#discussion_r369210897
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -484,6 +484,24 @@ in {
> [...]
> +          MemoryDenyWriteExecute = true;
> +          NoNewPrivileges = true;
> +          PrivateDevices = true;
> +          PrivateMounts = true;
> +          PrivateTmp = true;
> +          PrivateUsers = true;
> +          ProtectControlGroups = true;
> +          ProtectHostname = true;

More a curious question: Can the process change its hostname in first place, if it isn't run as root?
