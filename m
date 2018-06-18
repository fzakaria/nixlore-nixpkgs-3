From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Mon, 18 Jun 2018 18:00:06 +0000
Message-ID: <41935.rc196170940@nixpkgs.nixlore.dev>
In-Reply-To: <41935.rc195203710@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev> <41935.rc195203710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#discussion_r196170940
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -73,6 +77,7 @@ _multioutConfig() {
>          --docdir=${!outputDoc}/share/doc/${shareDocName} \
>          --libdir=${!outputLib}/lib --libexecdir=${!outputLib}/libexec \
>          --localedir=${!outputLib}/share/locale \
> +        --enable-static \

_If_ doing this, we should better also remove the `--disable-static` flag (on line ~963).
