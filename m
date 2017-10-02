From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Mon, 02 Oct 2017 17:25:21 +0000
Message-ID: <29396.rc142201884@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r142201884
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binutils-wrapper/setup-hook.sh b/pkgs/build-support/binutils-wrapper/setup-hook.sh
> @@ -0,0 +1,63 @@
> [...]
> +        PATH=$_PATH type -p "@binPrefix@${cmd}" > /dev/null
> +    then
> +        export "${role}$(echo "$cmd" | tr "[:lower:]" "[:upper:]")=@binPrefix@${cmd}";
> +    fi
> +done
> +
> +# No local scope in sourced file
> +unset role cmd

@edolstra added a commit to fix the `CMD=windres` issue you pointed out in https://github.com/NixOS/nixpkgs/issues/29846 .
