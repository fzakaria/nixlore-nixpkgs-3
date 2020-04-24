From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: init at 1.8-23.9.2019
Date: Fri, 24 Apr 2020 19:53:31 +0000
Message-ID: <85897.rc414825445@nixpkgs.nixlore.dev>
In-Reply-To: <85897.rc414545063@nixpkgs.nixlore.dev>
References: <85897@nixpkgs.nixlore.dev> <85897.rc414545063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85897#discussion_r414825445
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/remarkable-toolchain/default.nix b/pkgs/development/tools/misc/remarkable/remarkable-toolchain/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    patchShebangs install-toolchain.sh
> +    sed -i -e '3,9d' install-toolchain.sh # breaks PATH
> +    sed -i 's|PYTHON=.*$|PYTHON=${python3}/bin/python|' install-toolchain.sh
> +    ./install-toolchain.sh -D -y -d $out

Sure; the `.sh` file is a small shell script and then a compressed archive appended on to the end of it. The shell script is an installer, which can be read by opening it in a text editor rather than running it (text editor needs to support large files, and probably will chug a bit on loading). This toolchain is a binary distribution. The purpose of this package is essentially to run this installer, and then let `autoPatchelfHook` do its magic to ensure that the resulting binaries work. I did try pretty hard to just extract the embedded archive and then do the install in the nix expression, but it kept breaking and requiring new hacks to make progress - in the end, it turned out to be not that hard to get the original install script to work. 

Lines 3-9 are the following:
```
[ -z "$ENVCLEANED" ] && exec /usr/bin/env -i ENVCLEANED=1 HOME="$HOME" \
	LC_ALL=en_US.UTF-8 \
	TERM=$TERM \
	http_proxy="$http_proxy" https_proxy="$https_proxy" ftp_proxy="$ftp_proxy" \
	no_proxy="$no_proxy" all_proxy="$all_proxy" GIT_PROXY_COMMAND="$GIT_PROXY_COMMAND" "$0" "$@"
[ -f /etc/environment ] && . /etc/environment
export PATH=`echo "$PATH" | sed -e 's/:\.//' -e 's/::/:/'`
```

which messes up the path. Removing those lines fixes this issue.

I actually don't know where the source comes from; I think it is cobbled together from various repositories in https://github.com/reMarkable. I actually guessed that the license was GPLv2 because that's what Linux uses.
