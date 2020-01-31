From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/httpd: module cleanup
Date: Fri, 31 Jan 2020 12:02:35 +0000
Message-ID: <78802.rc373447133@nixpkgs.nixlore.dev>
In-Reply-To: <78802.rc373445993@nixpkgs.nixlore.dev>
References: <78802@nixpkgs.nixlore.dev> <78802.rc373445993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78802#discussion_r373447133
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -689,6 +681,12 @@ in
>        "access_compat"
>      ];
>  
> +    systemd.tmpfiles.rules =
> +      let
> +        svc = config.systemd.services.httpd.serviceConfig;
> +      in
> +        [ "d '${cfg.logDir}' 0700 ${svc.User} ${svc.Group}" ];

I was a bit hesitant to do that... but yeah giving it more thought I believe you are correct. Will update.

Thanks!
