From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 16:46:11 +0000
Message-ID: <36927.rc175295264@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175295264
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,567 @@
> [...]
> +    borg create \
> +      --compression ${cfg.compression} \
> +      --exclude-from ${mkExcludeFile cfg} \
> +      $extraCreateArgs \
> +      "::$archiveName$archiveSuffix" \
> +      ${escapeShellArgs cfg.paths}
> +  '' + optionalString cfg.appendFailedSuffix ''
> +    # --exit-status makes jq fail if .archive.name is not found

The above comment can be removed (jq isn't used anymore).
