From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Sat, 01 Oct 2016 15:35:15 +0000
Message-ID: <18973.rc81452077@nixpkgs.nixlore.dev>
In-Reply-To: <18973.patch.4fe5d061a06c@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev> <18973.patch.4fe5d061a06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#discussion_r81452077
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -100,6 +98,17 @@ in
> [...]
> +      openDefaultPorts = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Open the default ports in the firewall:
> +            - TCP 22000 for transfers
> +            - UDP 21027 for discovery
> +          You probably only want to disable this if you are running a single instance on this machine.

I found that sentence a bit difficult to read. How about "You probably want to enable this if you are running syncthing on multiple machines."?
