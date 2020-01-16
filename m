From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 17:29:00 +0000
Message-ID: <77830.rc367552690@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc367550574@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc367550574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367552690
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,281 @@
> [...]
> +    ${toString cfg.acl}
> +  '';
> +
> +  dokuwikiLocalConfig = pkgs.writeText "local.php" ''
> +    <?php
> +    $conf['savedir'] = '${cfg.stateDir}';
> +    ${toString cfg.extraConfig}
> +  '';

That's exactly how dokuwiki generates these files: https://github.com/splitbrain/dokuwiki/blob/master/conf/local.php.dist
