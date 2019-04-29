From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 29 Apr 2019 09:40:29 +0000
Message-ID: <44086.rc279295727@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc278917374@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc278917374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r279295727
X-GitHub-Login: erikarvstedt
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

The correct form would be `paperless.pythonEnv.interpreter`.
`setupEnv` already handles all these details, so I'd rather not repeat them to keep it DRY.
