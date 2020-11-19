From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 19 Nov 2020 18:05:16 +0000
Message-ID: <64319.rc527092335@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r527092335
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +runCommand "cling-${unwrapped.version}" {
> +  buildInputs = [ makeWrapper ];
> +  inherit unwrapped flags;
> +  inherit (unwrapped) meta;
> +} ''
> +  makeWrapper $unwrapped/bin/cling $out/bin/cling \
> +    --add-flags "$(cat ${compilerIncludeFlags})" \

```suggestion
    --add-flags "$(cat "$compilerIncludeFlags")" \
```
