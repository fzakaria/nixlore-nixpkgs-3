From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Always export environment variables for binutils
Date: Sun, 16 Jul 2017 00:36:11 +0000
Message-ID: <27415.rc127595955@nixpkgs.nixlore.dev>
In-Reply-To: <27415.patch.3739858571e2@nixpkgs.nixlore.dev>
References: <27415@nixpkgs.nixlore.dev> <27415.patch.3739858571e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27415#discussion_r127595955
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
> @@ -39,9 +37,26 @@ if [ -n "@coreutils_bin@" ]; then
> [...]
> +for CMD in \
> +    cpp \
> +    ar as nm objcopy ranlib strip strings size ld windres
> +do
> +    if
> +        PATH=$_PATH type -p "@binPrefix@$CMD" > /dev/null
> +    then
> +        export "${ENV_PREFIX}${CMD^^}=@binPrefix@${CMD}";

@Dridus Sorry but I changed it back as new we require newish bash anyways.
