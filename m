From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Wed, 28 Feb 2018 21:37:52 +0000
Message-ID: <35443.rc171393280@nixpkgs.nixlore.dev>
In-Reply-To: <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev> <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#discussion_r171393280
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -140,130 +182,105 @@ in
> [...]
> -        mkdir -p ${cfg.baseDir}/webapps
> -        chown ${cfg.user}:${cfg.group} ${cfg.baseDir}/webapps
> +          -e 's|shared.loader=|shared.loader=''${catalina.base}/shared/lib/*.jar|' \
> +          ${tomcat}/conf/catalina.properties > ${cfg.baseDir}/conf/catalina.properties
> +
> +        ${if cfg.serverXml != "" then ''
> +          cat <<'EOF' > ${cfg.baseDir}/conf/server.xml
> +          ${cfg.serverXml}EOF

Another way to do the same, without heredocs
```
cp -f ${pkgs.writeTextDir "server.xml" cfg.serverXml}/* ${cfg.baseDir}/conf/
```
