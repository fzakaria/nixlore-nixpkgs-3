From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linking hack for macOS Sierra
Date: Tue, 01 Aug 2017 22:41:09 +0000
Message-ID: <27536.rc130747342@nixpkgs.nixlore.dev>
In-Reply-To: <27536.rc130589529@nixpkgs.nixlore.dev>
References: <27536@nixpkgs.nixlore.dev> <27536.rc130589529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27536#discussion_r130747342
X-GitHub-Login: shlevy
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

I just mean the standard `--` to separate command line flags from files that start with `--`, no idea if ld supports it but most tools do.
