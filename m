From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Sun, 05 Apr 2020 13:56:55 +0000
Message-ID: <83851.rc403705481@nixpkgs.nixlore.dev>
In-Reply-To: <83851.patch.114c950a1131@nixpkgs.nixlore.dev>
References: <83851@nixpkgs.nixlore.dev> <83851.patch.114c950a1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83851#discussion_r403705481
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/whirlpool-gui/default.nix b/pkgs/applications/blockchains/whirlpool-gui/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    # Fixup "resolved"-entries in yarn.lock to match our offline cache
> +    fixup_yarn_lock yarn.lock
> +
> +    # install build dependencies and patch shebangs
> +    yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
> +    patchShebangs node_modules/
> +  '';

Surely there are other yarn packages in Nix that have a well established pattern for this, and we don't need to re-implement it ourselves?

I'd take a look at `mkYarnPackage` and see if it can do what you need, like this one does:
https://github.com/NixOS/nixpkgs/blob/820cc39ad4dbadb75625b7623534ea09ba5536d8/pkgs/servers/monitoring/prometheus/default.nix#L13
