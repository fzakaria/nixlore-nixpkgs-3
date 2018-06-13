From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Wed, 13 Jun 2018 19:13:57 +0000
Message-ID: <41935.rc195203710@nixpkgs.nixlore.dev>
In-Reply-To: <41935.patch.7ba86ce7481e@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev> <41935.patch.7ba86ce7481e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#discussion_r195203710
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -73,6 +77,7 @@ _multioutConfig() {
>          --docdir=${!outputDoc}/share/doc/${shareDocName} \
>          --libdir=${!outputLib}/lib --libexecdir=${!outputLib}/libexec \
>          --localedir=${!outputLib}/share/locale \
> +        --enable-static \

Certainly this should only be added if there is a `static` output. Even then, I fear it is to prescriptive but I'd love to be wrong!
