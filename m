From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] telnetd: init module
Date: Tue, 08 May 2018 06:27:37 +0000
Message-ID: <40160.rc186627650@nixpkgs.nixlore.dev>
In-Reply-To: <40160.patch.534159a403b1@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev> <40160.patch.534159a403b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160#discussion_r186627650
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  options.services.telnet = {
> +
> +    enable = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = ''
> +        Enable telnetd.

I am not sure if we should put a warning here since due missing encryption telnet should be only used in trusted networks. Also your mininet example might be about man-in-the-middle attacks on telnet.
