From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:14:36 +0000
Message-ID: <513364.rc3408739908@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408668984@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408668984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408739908
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613231436.Q1Ah7MAljsARCgSlPKdEtRWU5dWJKPoz_vRKZBd6ldI@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    "DESTDIR=${placeholder "out"}"
> +    "SITEPY=${placeholder "out"}/${pythonEnv.sitePackages}"
> +  ];
> +
> +  # for some installabales, the `--prefix` configure flag and `DESTDIR` makeflag are concatenated.
> +  postInstall = ''
> +    cp --archive --link --update=none-fail -- "$out$out/"* "$out/"
> +    rm --recursive -- "$out/nix" # TODO don't hardcode /nix as store path

Excellent, TDIL!
