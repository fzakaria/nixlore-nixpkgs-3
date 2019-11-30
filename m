From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sat, 30 Nov 2019 20:27:23 +0000
Message-ID: <72060.rc352302855@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r352302855
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,130 @@
> [...]
> +            };
> +
> +            extraArgs = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "--sshport 2222" ];
> +              description = "Extra syncoid arguments for this command.";
> +            };

One suggestion: make it slightly easier for the user to do raw sends (e.g. of encrypted datasets) with ZoL 0.8. One way to do this might be to add an option for `--sendoptions` since it's going to be fairly common. That way, users can do `sendOptions = "w"` for raw sends instead of `extraArgs = ["--sendoptions w"]`

Alternatively, could just do `raw = true`. What do you think about the interface for this?
