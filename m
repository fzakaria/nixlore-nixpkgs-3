From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: preserve times, resolves #33084
Date: Fri, 05 Jan 2018 08:59:29 +0000
Message-ID: <33281.rc159831801@nixpkgs.nixlore.dev>
In-Reply-To: <33281.rc159278719@nixpkgs.nixlore.dev>
References: <33281@nixpkgs.nixlore.dev> <33281.rc159278719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33281#discussion_r159831801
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
> +                cp -p "$f" "$f.tmp"

That file does not exists before `cp` -> sed edit `$f` inplace.
