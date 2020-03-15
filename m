From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2019 -> 2019-final
Date: Sun, 15 Mar 2020 15:34:50 +0000
Message-ID: <82199.rc392685103@nixpkgs.nixlore.dev>
In-Reply-To: <82199.patch.d9fb53ddd63e@nixpkgs.nixlore.dev>
References: <82199@nixpkgs.nixlore.dev> <82199.patch.d9fb53ddd63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82199#discussion_r392685103
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/fixHashes.awk b/pkgs/tools/typesetting/tex/texlive/fixHashes.awk
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env gawk -f

By default, passing args to something under `/usr/bin/env` doesn't work.  On my machine it gives this:

```console
$ nix-build ../../../../.. -Q --no-out-link -A texlive.scheme-full.pkgs | ./fixHashes.awk > ./fixedHashes-new.nix
/usr/bin/env: ‘gawk -f’: No such file or directory
/usr/bin/env: use -[v]S to pass options in shebang lines
```

If we make this change, it works provided the user has a new enough coreutils, which NixOS does:

```suggestion
#!/usr/bin/env -S gawk -f
```

https://www.gnu.org/software/coreutils/manual/html_node/env-invocation.html#g_t_002dS_002f_002d_002dsplit_002dstring-usage-in-scripts
