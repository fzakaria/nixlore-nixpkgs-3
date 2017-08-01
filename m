From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 14:19:08 +0000
Message-ID: <27536.rc130620269@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130589937@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130620269
X-GitHub-Login: Ericson2314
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

Neither do I. But I couldn't think of anything better without much more work.
