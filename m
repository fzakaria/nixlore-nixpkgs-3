From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Wed, 28 Feb 2018 21:31:45 +0000
Message-ID: <35443.rc171391703@nixpkgs.nixlore.dev>
In-Reply-To: <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev> <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#discussion_r171391703
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -36,42 +32,76 @@ in
> [...]
>        group = mkOption {
> +        type = types.str;
>          default = "tomcat";
>          description = "Group account under which Apache Tomcat runs.";
>        };
>  
>        javaOpts = mkOption {
> +        type = types.str;

I wish `javaOpts` would have type `listOf str`. This, however, requires some backwards compatible code and extra warning for old setups.
