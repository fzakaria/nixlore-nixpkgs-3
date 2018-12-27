From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 14:56:11 +0000
Message-ID: <44086.rc244167887@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244167887
X-GitHub-Login: dotlambda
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

```suggestion
  envVarDefs = mapAttrsToList (n: v: "export ${n}=${lib.escapeShellArg v}") envVars;
```
However, I'm not a shell scripting expert. Better double check  whether this does the right thing in `lib/strings.nix`.
