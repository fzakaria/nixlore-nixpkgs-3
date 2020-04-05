From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 05 Apr 2020 09:40:45 +0000
Message-ID: <84324.rc403675946@nixpkgs.nixlore.dev>
In-Reply-To: <84324.rc403672298@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.rc403672298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r403675946
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,165 @@
> [...]
> +        '';
> +      };
> +
> +      baseDir = mkOption {
> +        type = types.path;
> +        default = "/var/tmp/icecc-daemon";
> +        description = ''
> +          Maximum size in Megabytes of cache used to store compile environments of compile clients.

Yes, I need to fix the description. Reasoning behind this was to give the user the ability to put this on a different partition, I'd be fine with removing this too. The compile environments stored there can get quite large, but size can be restricted as well. IDK, open to options.

> Does this path really need to be customizable ? For example I expect the command will break if this contains spaces.

Hm, the `type = types.path` is not enough for that? It needs extra escaping?
