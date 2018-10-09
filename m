From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weechat: add setuid wrapper for `screen' to ensure true multiuser capabilities
Date: Tue, 09 Oct 2018 23:40:20 +0000
Message-ID: <48131.rc223897959@nixpkgs.nixlore.dev>
In-Reply-To: <48131.patch.018573b7579b@nixpkgs.nixlore.dev>
References: <48131@nixpkgs.nixlore.dev> <48131.patch.018573b7579b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48131#discussion_r223897959
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
> @@ -46,10 +46,12 @@ in
>          Group = "weechat";
>          RemainAfterExit = "yes";
>        };
> -      script = "exec ${pkgs.screen}/bin/screen -Dm -S ${cfg.sessionName} ${cfg.binary}";
> +      script = "exec /run/wrappers/bin/screen -Dm -S ${cfg.sessionName} ${cfg.binary}";

You may want this to be `${config.security.wrapperDir}/bin/screen`?  It appears that a lot of places hard-code the path `/run/wrappers`, so not super-clear that this is a huge deal 😃
