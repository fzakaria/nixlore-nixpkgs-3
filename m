From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sat, 06 Jan 2018 23:53:08 +0000
Message-ID: <33523.rc160037607@nixpkgs.nixlore.dev>
In-Reply-To: <33523.rc160031252@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev> <33523.rc160031252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#discussion_r160037607
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = "Weechat state directory.";
> +      type = types.str;
> +      default = "/var/lib/weechat";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users = {

There are quite a few NixOS services that could benefit from running multiple copies. Tor, for example, is one of them, if someone is running an exit node and has multiple IPv4 addresses, it would make sense to run one instance of Tor per IPv4 address.

I think this should be implemented through containers rather than by adding complexity to each service that might benefit from this.
