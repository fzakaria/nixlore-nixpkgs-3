From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: do not run anything as root
Date: Mon, 25 Feb 2019 22:47:45 +0000
Message-ID: <56304.rc260053239@nixpkgs.nixlore.dev>
In-Reply-To: <56304.patch.6e4960c563ee@nixpkgs.nixlore.dev>
References: <56304@nixpkgs.nixlore.dev> <56304.patch.6e4960c563ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56304#discussion_r260053239
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -718,14 +720,10 @@ in
> [...]
>            ''
> -            mkdir -m 0750 -p ${mainCfg.stateDir}
> -            [ $(id -u) != 0 ] || chown root.${mainCfg.group} ${mainCfg.stateDir}
>              ${optionalString version24 ''
> -              mkdir -m 0750 -p "${mainCfg.stateDir}/runtime"
> -              [ $(id -u) != 0 ] || chown root.${mainCfg.group} "${mainCfg.stateDir}/runtime"
> +              test -d ${mainCfg.stateDir}/runtime || mkdir -m 0750 -p ${mainCfg.stateDir}/runtime
> +              test `stat -c %a ${mainCfg.stateDir}/runtime` = "750" || chmod 750 ${mainCfg.stateDir}/runtime

and here...
