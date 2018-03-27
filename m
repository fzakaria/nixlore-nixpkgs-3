From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 17:35:19 +0000
Message-ID: <37840.rc177509500@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#discussion_r177509500
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -0,0 +1,131 @@
> [...]
> +# instance, if your program needs to use "ps", just list it as a build
> +# input, not "procps" which requires Linux.
> +
> +let
> +
> +  singleBinary = cmd: providers:
> +    if builtins.hasAttr hostPlatform.parsed.kernel.name providers then
> +      runCommand cmd {} ''

I'd like to do a passthru var here that points to "$out/bin/${cmd}". Does anyone know if this is possible (without placeholder).
