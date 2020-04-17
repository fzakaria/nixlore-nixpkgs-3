From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Fri, 17 Apr 2020 00:17:15 +0000
Message-ID: <84377.rc409921144@nixpkgs.nixlore.dev>
In-Reply-To: <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r409921144
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat/default.nix b/nixos/modules/services/web-servers/tomcat/default.nix
> @@ -0,0 +1,480 @@
> [...]
> +      ''
> +        <Host ${concatStringsSep " " (mapAttrsToList (k: v: "${k}=\"${toStr v}\"") (defaultAttrs // hostOpts.settings))}>
> +          ${concatMapStrings (alias: "<Alias>${alias}</Alias>") hostOpts.serverAliases}
> +          ${acmeChallenge}
> +          ${robotsEntries}
> +          <Valve
> +            className="org.apache.catalina.valves.AccessLogValve"
> +            directory="${logsDir}"

in my case I had this commented out, because tomcats was behind nginx, so we had already access logs:
```
              # disable access log (we use nginx instead)
              sed -i -e 's/<Valve className="org.apache.catalina.valves.AccessLogValve"/<!--Valve className="org.apache.catalina.valves.AccessLogValve"/g' \
                     -e '/;%r&quot; %s %b" \/>/a -->' \
                  $out/conf/server.xml
```
