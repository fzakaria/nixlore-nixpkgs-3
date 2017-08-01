From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 20:40:28 +0000
Message-ID: <27536.rc130721963@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130589529@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130589529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130721963
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/cc-wrapper/macos-sierra-reexport-hack.bash
> @@ -0,0 +1,103 @@
> [...]
> +declare -r recurThreshold=300
> +
> +declare overflowCount=0
> +for ((n=0; n < $#; ++n)); do
> +    case "${!n}" in
> +        -l*) let overflowCount+=1 ;;
> +        -reexport-l*) let overflowCount+=1 ;;
> +        *) ;;

You mean just plain paths to dylibs passed in? I didn't see any `--` in the man page.
