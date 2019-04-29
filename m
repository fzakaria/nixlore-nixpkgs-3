From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Mon, 29 Apr 2019 21:28:03 +0000
Message-ID: <60436.rc279546751@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r279546751
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    wikipath = mkOption {
> +      type = types.path;
> +      default = "/var/lib/tiddlywiki";
> +      description = "Path to wiki folder.";
> +    };
> +
> +    listen = mkOption {

The option `listen` is mostly used by other modules to specify the bind address. It seems like `listenOptions` or `extraOptions` might make more sense.
