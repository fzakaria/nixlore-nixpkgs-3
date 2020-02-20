From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: made phantomjs2 optional
Date: Thu, 20 Feb 2020 22:25:42 +0000
Message-ID: <80666.rc382292843@nixpkgs.nixlore.dev>
In-Reply-To: <80666.patch.9f0014b6f209@nixpkgs.nixlore.dev>
References: <80666@nixpkgs.nixlore.dev> <80666.patch.9f0014b6f209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80666#discussion_r382292843
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -31,6 +31,7 @@ buildGoPackage rec {
>      tar -xvf $srcStatic
>      mkdir -p $bin/share/grafana
>      mv grafana-*/{public,conf,tools} $bin/share/grafana/
> +  '' + lib.optionalString phantomJsSupport ''

For what exactly do we need `phantomjs2`? Isn't the project dead anyway?
