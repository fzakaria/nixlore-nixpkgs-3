From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Wed, 04 Sep 2019 17:29:14 +0000
Message-ID: <67942.rc320882543@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r320882543
X-GitHub-Login: jtojnar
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

Would something like this work

```suggestion
            session required pam_env.so conffile=${config.system.build.pamEnvironment} readenv=0
```

[`pam_env(8)`](https://linux.die.net/man/8/pam_env)
