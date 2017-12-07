From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] syncserver service: follow-up of #28189
Date: Thu, 07 Dec 2017 10:09:13 +0000
Message-ID: <29869.rc155477962@nixpkgs.nixlore.dev>
In-Reply-To: <29869.patch.ae416b47cf2a@nixpkgs.nixlore.dev>
References: <29869@nixpkgs.nixlore.dev> <29869.patch.ae416b47cf2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29869#discussion_r155477962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -70,18 +72,6 @@ in
> [...]
> -        description = "User account under which syncserver runs.";
> -      };
> -
> -      group = mkOption {
> -        type = types.str;
> -        default = "syncserver";
> -        description = "Group account under which syncserver runs.";
> -      };

Can you add this to `nixos/modules/rename.nix` using `mkRemovedOptionModule`?
