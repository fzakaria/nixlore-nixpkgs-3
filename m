From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sat, 25 Apr 2020 18:00:36 +0000
Message-ID: <85026.rc415112012@nixpkgs.nixlore.dev>
In-Reply-To: <85026.patch.72636bc2f632@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev> <85026.patch.72636bc2f632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#discussion_r415112012
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -332,33 +332,34 @@ mapAliases ({
>    pg_tmp = ephemeralpg; # added 2018-01-16
>  
>    php-embed = throw ''
> -    php*-embed has been dropped, you can build the same package by using
> -     something similar with this following snippet:
> -    (php74.override { config.php.embed = true; config.php.apxs2 = false; })
> +    php*-embed has been dropped, you can build the something similar

this sentence seems wrong to me. I assume the `the` is superfluous?
