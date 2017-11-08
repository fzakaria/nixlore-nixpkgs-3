From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: add config.php.mysqlnd option
Date: Wed, 08 Nov 2017 01:49:29 +0000
Message-ID: <31170.rc149556797@nixpkgs.nixlore.dev>
In-Reply-To: <31170.rc149556194@nixpkgs.nixlore.dev>
References: <31170@nixpkgs.nixlore.dev> <31170.rc149556194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31170#discussion_r149556797
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -11,6 +11,8 @@ let
>  
>      let php7 = lib.versionAtLeast version "7.0";
>          mysqlHeaders = mysql.lib.dev or mysql;
> +        mysqlndSupport = config.php.mysqlnd or false;
> +        mysqlBuildInputs = if mysqlndSupport then [] else [ mysqlHeaders ];

You've reversed the condition.
