From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waf: Added support for optional extra tools
Date: Thu, 13 Jun 2019 17:59:44 +0000
Message-ID: <63042.rc293506372@nixpkgs.nixlore.dev>
In-Reply-To: <63042.rc293463093@nixpkgs.nixlore.dev>
References: <63042@nixpkgs.nixlore.dev> <63042.rc293463093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63042#discussion_r293506372
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
> @@ -1,5 +1,12 @@
> [...]
> -
> +{ stdenv, fetchFromGitLab, fetchpatch, python, ensureNewerSourcesForZipFilesHook
> +# optional list of extra waf tools, e.g. `[ "doxygen" "pytest" ]`
> +, withTools ? [ ]
> +}:
> +let
> +  wafToolsArg = with stdenv.lib.strings;
> +    if builtins.length withTools > 0 then "--tools=\"${concatStringsSep "," withTools}\""

Thanks for looking out for me, I'm not really fluent in Nix yet. I've updated the commit to reflect this.
