From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 28 Dec 2018 22:19:50 +0000
Message-ID: <44086.rc244418591@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc244167887@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc244167887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244418591
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/withConfig.nix b/pkgs/applications/office/paperless/withConfig.nix
> @@ -0,0 +1,58 @@
> [...]
> +  envVars = (optionalAttrs (dataDir != null) {
> +    PAPERLESS_CONSUMPTION_DIR = "${dir}/consume";
> +    PAPERLESS_MEDIADIR = "${dir}/media";
> +    PAPERLESS_STATICDIR = "${dir}/static";
> +    PAPERLESS_DBDIR = "${dir}";
> +  }) // config;
> +
> +  envVarDefs = mapAttrsToList (n: v: ''export ${n}="${toString v}"'') envVars;

This was intentional. See the description of `extraConfig` where the option value is a shell statement:
```
extraConfig.PAPERLESS_PASSPHRASE = "$(< /etc/my_passphrase_file)";
```
`PAPERLESS_PASSPHRASE` and `PAPERLESS_EMAIL_SECRET` are the only options where the
shell evaluation would be relevant.
Curiously, these are also the only options where their literal value could collide with the shell syntax.
Both options are rather obscure and don't warrant dedicated nixos options, so I've left the code unchanged and added a note regarding the shell evaluation in the description: https://github.com/NixOS/nixpkgs/pull/44086/commits/554e5f75d9fd79543428159bd2f1738d35989f3c
