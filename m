From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: bs=1000000 for dd args
Date: Fri, 18 Jan 2019 17:45:16 +0000
Message-ID: <54280.rc249129387@nixpkgs.nixlore.dev>
In-Reply-To: <54280.rc249121776@nixpkgs.nixlore.dev>
References: <54280@nixpkgs.nixlore.dev> <54280.rc249121776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54280#discussion_r249129387
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.xml b/nixos/doc/manual/installation/installing-usb.xml
> @@ -23,7 +23,7 @@ $ diskutil list
>  [..]
>  $ diskutil unmountDisk diskN
>  Unmount of all volumes on diskN was successful
> -$ sudo dd bs=1m if=nix.iso of=/dev/rdiskN
> +$ sudo dd bs=1000000 if=nix.iso of=/dev/rdiskN

You can't *control* cp's buffer size, which might be relevant to performance here. `dd`, when used with a byte-size is more universal. Though here the instructions are darwin-specific. Do we know whether all expected darwin `dd` fail with `1m`? The linked issue seems to suggest it would handle only lowercases?

(`cp` could be more performant if the system does the right things I guess)

(final edit) an unknown revision of macOS has this in its man page:

> Where sizes are specified, a decimal, octal, or hexadecimal number of bytes is expected. If the number ends with a b, k, m, g, or w, the number is multiplied by 512, 1024 (1K), 1048576 (1M), 1073741824 (1G) or the number of bytes in an integer, respectively. Two or more numbers can be separated by an x to indicate a product. 

— https://ss64.com/osx/dd.html
