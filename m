From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Tue, 15 Aug 2017 09:33:43 +0000
Message-ID: <28189.rc133151448@nixpkgs.nixlore.dev>
In-Reply-To: <28189.patch.69a4836df5f5@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev> <28189.patch.69a4836df5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#discussion_r133151448
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -65,6 +70,18 @@ in
>          '';
>        };
>  
> +      user = mkOption {
> +        type = types.str;
> +        default = "syncserver";
> +        description = "User account under which syncserver runs.";
> +      };

Is there a reason you want to make this configurable?

I don't know enough about the firefox sync server but I prefer to make the user not configurable as it makes things simpler.

In my opinion it only makes sense to be able to change the user if the user needs to access data that belongs to the desktop user that has a name that isn't known in advance for example.
