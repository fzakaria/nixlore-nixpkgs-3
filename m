From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tt-rss: small improvements
Date: Mon, 18 May 2020 00:36:05 +0000
Message-ID: <87261.rc426324040@nixpkgs.nixlore.dev>
In-Reply-To: <87261.patch.8fc8eec0e769@nixpkgs.nixlore.dev>
References: <87261@nixpkgs.nixlore.dev> <87261.patch.8fc8eec0e769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87261#discussion_r426324040
X-GitHub-Login: aanderse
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

@symphorien see https://github.com/NixOS/nixpkgs/issues/86797#issuecomment-629872567 and let me know what you think :thinking:
