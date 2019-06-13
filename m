From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waf: Added support for optional extra tools
Date: Thu, 13 Jun 2019 16:15:05 +0000
Message-ID: <63042.rc293463093@nixpkgs.nixlore.dev>
In-Reply-To: <63042.patch.889e01b57c2c@nixpkgs.nixlore.dev>
References: <63042@nixpkgs.nixlore.dev> <63042.patch.889e01b57c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63042#discussion_r293463093
X-GitHub-Login: veprbl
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

I was thinking about exactly this kind of implementation. There is a small issue with this one though, it is that it prevents user from setting "--tools" to just empty list (I'm not sure what would be the use case for that, but just in case someone needs that). The default value of `withTools` could be changed to `null` and then checked using `isNull`.

You use `with stdenv.lib.strings;`, but only take `concatStringsSep` from it. Perhaps you also wanted to use `optionalString` instead of `if`?
