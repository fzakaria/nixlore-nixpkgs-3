From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: preserve times, resolves #33084
Date: Mon, 01 Jan 2018 21:52:39 +0000
Message-ID: <33281.rc159164496@nixpkgs.nixlore.dev>
In-Reply-To: <33281.rc159162672@nixpkgs.nixlore.dev>
References: <33281@nixpkgs.nixlore.dev> <33281.rc159162672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33281#discussion_r159164496
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -54,7 +54,11 @@ patchShebangs() {
>                  echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
>                  # escape the escape chars so that sed doesn't interpret them
>                  escapedInterpreterLine=$(echo "$newInterpreterLine" | sed 's|\\|\\\\|g')
> +                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33084

It seems error-prone to convert `%y` format into format accepted by `touch`. If local suffix is problematic, `mktemp` could be used in beginning of `patchShebangs` to reserve a unique file name in `/tmp` and then that one file can be used as a buffer.
