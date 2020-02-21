From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: made phantomjs2 optional
Date: Fri, 21 Feb 2020 06:39:23 +0000
Message-ID: <80666.rc382418896@nixpkgs.nixlore.dev>
In-Reply-To: <80666.rc382292843@nixpkgs.nixlore.dev>
References: <80666@nixpkgs.nixlore.dev> <80666.rc382292843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80666#discussion_r382418896
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -31,6 +31,7 @@ buildGoPackage rec {
>      tar -xvf $srcStatic
>      mkdir -p $bin/share/grafana
>      mv grafana-*/{public,conf,tools} $bin/share/grafana/
> +  '' + lib.optionalString phantomJsSupport ''

Phantomjs is used for image rendering. The project is abandonned since 2016.

Grafana deprecated it: https://grafana.com/docs/grafana/latest/guides/whats-new-in-v6-4/

Is everyone OK to juste remove it from grafana altogether ?

Should I close this PR and open a new one with phantomjs removed ?
