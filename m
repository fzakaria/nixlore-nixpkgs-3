From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add ipvlan option
Date: Tue, 23 Oct 2018 09:54:41 +0000
Message-ID: <48753.rc227315454@nixpkgs.nixlore.dev>
In-Reply-To: <48753.patch.9a7ee6967e7c@nixpkgs.nixlore.dev>
References: <48753@nixpkgs.nixlore.dev> <48753.patch.9a7ee6967e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48753#discussion_r227315454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -368,6 +368,78 @@ let
> [...]
> +          matchConfig.Name = "ipvlan";
> +          networkConfig = {
> +            DHCP = "yes";
> +          };
> +          dhcpConfig = {
> +            RequestBroadcast = true;
> +            # NOTE: Why is this required for scripted/dhcpcd but not networkd?
> +            # ClientIdentifier = "00:11:22:33:44:55:66:77:88:99";

I think dhcpcd does use mac addresses while networkd uses duid by default for dhcp.
