From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Thu, 01 Mar 2018 09:28:30 +0000
Message-ID: <35443.rc171501846@nixpkgs.nixlore.dev>
In-Reply-To: <35443.rc171391703@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev> <35443.rc171391703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#discussion_r171501846
X-GitHub-Login: Mic92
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

We could accept both actually.
