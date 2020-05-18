From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tt-rss: small improvements
Date: Mon, 18 May 2020 20:40:32 +0000
Message-ID: <87261.rc426881426@nixpkgs.nixlore.dev>
In-Reply-To: <87261.rc426324040@nixpkgs.nixlore.dev>
References: <87261@nixpkgs.nixlore.dev> <87261.rc426324040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87261#discussion_r426881426
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -631,9 +631,12 @@ let
> [...]
>            Group = "tt_rss";
> -          ExecStart = "${pkgs.php}/bin/php ${cfg.root}/update.php --daemon";
> +          ExecStart = "${pkgs.php}/bin/php ${cfg.root}/update.php --daemon --quiet";
>            StandardOutput = "syslog";
>            StandardError = "syslog";
> +          Restart = "on-failure";
> +          RestartSec = "60";
> +          SyslogIdentifier = "tt-rss";

For tt-rss it is because otherwise it is logged as php, not tt-rss, so this is orthogonal to the naming of start scripts.
