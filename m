From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: More intelligent sierra hack
Date: Fri, 13 Apr 2018 06:46:21 +0000
Message-ID: <38881.rc181298303@nixpkgs.nixlore.dev>
In-Reply-To: <38881.patch.1a72330ab067@nixpkgs.nixlore.dev>
References: <38881@nixpkgs.nixlore.dev> <38881.patch.1a72330ab067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38881#discussion_r181298303
X-GitHub-Login: LnL7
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

Something like `lifboo.so.2` is also pretty common.
