From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsq: 0.3.5 -> 1.1.0, add nixos/nsq
Date: Thu, 28 Mar 2019 21:42:54 +0000
Message-ID: <57913.rc270210701@nixpkgs.nixlore.dev>
In-Reply-To: <57913.patch.78d8c92ff91b@nixpkgs.nixlore.dev>
References: <57913@nixpkgs.nixlore.dev> <57913.patch.78d8c92ff91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57913#discussion_r270210701
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsq.nix b/nixos/modules/services/networking/nsq.nix
> @@ -0,0 +1,299 @@
> [...]
> +        < ${pkgs.writeText "${name}.json" (builtins.toJSON attrs)} \
> +        > $out
> +    '';
> +
> +  # Configuration for nsqd as a Nix attrset:
> +  nsqdConfig = recursiveUpdate {
> +    mem_queue_size = cfg.nsqd.queueSize;
> +    data_path = "${cfg.dataDir}/nsqd";

This would be `/var/lib/nsqd`.
