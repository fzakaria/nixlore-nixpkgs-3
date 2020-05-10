From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Sun, 10 May 2020 01:10:45 +0000
Message-ID: <84377.rc422567681@nixpkgs.nixlore.dev>
In-Reply-To: <84377.rc409921144@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.rc409921144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r422567681
X-GitHub-Login: aanderse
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

Makes sense. I made `virtualHosts.logFormat` of `type` `nullOr str` so that when `logFormat = null;` is passed no logging will occur. Thanks for the suggestion :+1:
