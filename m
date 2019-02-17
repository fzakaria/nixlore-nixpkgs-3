From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 17 Feb 2019 17:07:26 +0000
Message-ID: <55422.rc257513817@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r257513817
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,116 @@
> [...]
> +        type = types.string;
> +        default = "mining-rig-name";
> +        description = "mining rig name";
> +      };
> +
> +      notify = mkOption {
> +        type = types.string;
> +        default = "email%40example.org";

when there is no sensible default, maybe specify an example instead of a default.
Same for the wallet, I guess.
