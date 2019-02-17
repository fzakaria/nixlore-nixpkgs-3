From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Init the module
Date: Sun, 17 Feb 2019 18:25:02 +0000
Message-ID: <55957.rc257516686@nixpkgs.nixlore.dev>
In-Reply-To: <55957.patch.1caa886f6c10@nixpkgs.nixlore.dev>
References: <55957@nixpkgs.nixlore.dev> <55957.patch.1caa886f6c10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55957#discussion_r257516686
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
> @@ -0,0 +1,626 @@
> [...]
> +
> +          ldapTimeout = mkOption {
> +            type = ints.positive;
> +            default = 5;
> +            description = "Connection timeout for every LDAP connection";
> +          };
> +
> +          sshPrivateKey = mkOption {

Please check if you can use a file path instead of str because as is, the privateKey is going to be in the /nix/store readable by everyone on the machine.
