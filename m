From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: More intelligent sierra hack
Date: Fri, 13 Apr 2018 17:11:06 +0000
Message-ID: <38881.rc181453150@nixpkgs.nixlore.dev>
In-Reply-To: <38881.rc181298303@nixpkgs.nixlore.dev>
References: <38881@nixpkgs.nixlore.dev> <38881.rc181298303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38881#discussion_r181453150
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/macos-sierra-reexport-hack.bash b/pkgs/build-support/bintools-wrapper/macos-sierra-reexport-hack.bash
> @@ -2,107 +2,245 @@
> [...]
> +            echo "cctools LD does not support '-l foo'" >&2
> +            exit 1
> +            ;;
> +        -lazy_library | -reexport_library | -upward_library | -weak_library)
> +            overflowCount+=1
> +            shift 2
> +            ;;
> +        -l* | *.so | *.dylib | -lazy-l* | -reexport-l* | -upward-l* | -weak-l*)

Oh true.
