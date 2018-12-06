From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Thu, 06 Dec 2018 10:31:03 +0000
Message-ID: <51551.rc239401109@nixpkgs.nixlore.dev>
In-Reply-To: <51551.rc238995549@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev> <51551.rc238995549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#discussion_r239401109
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -639,8 +638,18 @@ in
>          ''
>          ${cfg.preStart}
>          ${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
> +
> +        # The nginx configuration test might have created log files as root,
> +        # make sure the nginx user/group can write to them.
> +        chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}

There is no setuid binary:

    -r-x--x--- 1 nginx  nginx      17704 Dec  6 01:18 nginx

That binary is however able to listen on <1024 ports through capabilities. I think this could just be mode 500 though. Let me change that.
