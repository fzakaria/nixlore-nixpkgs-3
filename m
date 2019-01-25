From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 14:29:45 +0000
Message-ID: <44086.rc251003426@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc244167259@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc244167259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251003426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/withConfig.nix b/pkgs/applications/office/paperless/withConfig.nix
> @@ -0,0 +1,58 @@
> [...]
> +#
> +# Start web interface
> +# ./paperless runserver --noreload localhost:8000
> +
> +{ config ? {}, dataDir ? null, paperlessPkg ? paperless, extraCmds ? "" }:
> +with lib;
> +let
> +  dir = toString dataDir;

Yes, I don't think we usually do this.
