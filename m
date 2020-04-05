From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Sun, 05 Apr 2020 15:04:42 +0000
Message-ID: <83851.rc403714071@nixpkgs.nixlore.dev>
In-Reply-To: <83851.rc403705481@nixpkgs.nixlore.dev>
References: <83851@nixpkgs.nixlore.dev> <83851.rc403705481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83851#discussion_r403714071
X-GitHub-Login: offlinehacker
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

I have tried and it does not fit this package, as I just need to build statics and install only production dependencies
