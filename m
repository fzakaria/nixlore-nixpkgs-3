From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: preserve times, resolves #33084
Date: Tue, 02 Jan 2018 17:13:16 +0000
Message-ID: <33281.rc159270662@nixpkgs.nixlore.dev>
In-Reply-To: <33281.rc159162672@nixpkgs.nixlore.dev>
References: <33281@nixpkgs.nixlore.dev> <33281.rc159162672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33281#discussion_r159270662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -54,7 +54,11 @@ patchShebangs() {
>                  echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
>                  # escape the escape chars so that sed doesn't interpret them
>                  escapedInterpreterLine=$(echo "$newInterpreterLine" | sed 's|\\|\\\\|g')
> +                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33084

```
touch -d @$(stat -c '%Y' README.md)  default.nix
```

in the nixpkgs repo also works with busybox. There is no posix version of the `stat` command so there is no standard set of flags we would have to rely on.
