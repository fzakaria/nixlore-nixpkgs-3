From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Thu, 05 Sep 2019 21:45:16 +0000
Message-ID: <67942.rc321496912@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc320882543@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc320882543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r321496912
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -415,7 +415,7 @@ let
>  
>            # Session management.
>            ${optionalString cfg.setEnvironment ''
> -            session required pam_env.so envfile=${config.system.build.pamEnvironment}
> +            session required pam_env.so conffile=${config.system.build.pamEnvironment} envfile=/dev/null

The `readenv=0` option seemed to work fine so I've changed to that :+1:
