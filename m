From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 12:10:40 +0000
Message-ID: <27536.rc130589937@nixpkgs.nixlore.dev>
In-Reply-To: <27536.patch.14e05c30e85f@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.patch.14e05c30e85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130589937
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/macos-sierra-shared/default.nix b/pkgs/test/macos-sierra-shared/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  name = "macos-sierra-shared-test";
> +  buildInputs = [ good.finalExe bad.finalExe ];
> +  # TODO(@Ericson2314): Be impure or require exact MacOS version of builder?
> +  buildCommand = ''
> +    if bad-asdf
> +    then echo "bad-asdf can succeed on non-sierra, OK" >&2
> +    else echo "bad-asdf should fail on sierra, OK" >&2
> +    fi

I don't love that we won't be able to catch regressions due to the exe just no longer breaking the limit for some reason
