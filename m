From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 05 Oct 2026 12:50:48 +0000
Message-ID: <525946.rc4184156314@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.8d9f0dc01c68@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.8d9f0dc01c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4184156314
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005125048.U0Ue9xzTgYdzbpBPO7OdRALOnxhQoEIQx7Vwu7UoyTs@z>

> diff --git a/pkgs/by-name/lo/logstash8/package.nix b/pkgs/by-name/lo/logstash8/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    cp -r {Gemfile*,modules,vendor,lib,bin,config,data,logstash-core,logstash-core-plugin-api,x-pack} $out
> +
> +    sed -i "1s|#!/bin/bash|#!${bash}/bin/bash|" $out/bin/logstash $out/bin/logstash-plugin

can't we use patchShebangs for this?
