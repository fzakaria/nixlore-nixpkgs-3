From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Wed, 04 Dec 2019 05:38:31 +0000
Message-ID: <72060.rc353556871@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc352302855@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc352302855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r353556871
X-GitHub-Login: lopsided98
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

I added `sendOptions` and `recvOptions`. They are `separatedString " "` rather than `listOf str` because that better reflects how they are passed to syncoid, in that they are passed as a single string with no escaping.
