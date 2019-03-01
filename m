From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Update recommended nginx settings
Date: Fri, 01 Mar 2019 10:15:57 +0000
Message-ID: <56496.rc261547442@nixpkgs.nixlore.dev>
In-Reply-To: <56496.rc261243082@nixpkgs.nixlore.dev>
References: <56496@nixpkgs.nixlore.dev> <56496.rc261243082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56496#discussion_r261547442
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -469,10 +471,12 @@ in {
> [...]
>                add_header X-Download-Options noopen;
>                add_header X-Permitted-Cross-Domain-Policies none;
> +              add_header Referrer-Policy no-referrer;
>                error_page 403 /core/templates/403.php;
>                error_page 404 /core/templates/404.php;
>                client_max_body_size ${cfg.maxUploadSize};
>                fastcgi_buffers 64 4K;
> +              fastcgi_hide_header X-Powered-By;

@bachp Yes, I mean the global nginx module. It was just a thought, nothing to be added to this PR ;)
