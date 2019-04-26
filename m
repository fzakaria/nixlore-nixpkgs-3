From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 26 Apr 2019 11:58:08 +0000
Message-ID: <44086.rc278917374@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r278917374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/withConfig.nix b/pkgs/applications/office/paperless/withConfig.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ''}
> +  '';
> +
> +  runPaperless = writers.writeBash "paperless" ''
> +    set -e
> +    ${setupEnv}
> +    ${extraCmds}
> +    exec python $paperlessSrc/manage.py "$@"

```suggestion
    exec ${paperless.python.interpreter} $paperlessSrc/manage.py "$@"
```
