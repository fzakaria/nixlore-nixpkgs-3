From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Mon, 29 Jul 2019 15:56:40 +0000
Message-ID: <65397.rc308307559@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc308011051@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc308011051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308307559
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/sympa/default.nix b/pkgs/servers/mail/sympa/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  ];
> +
> +  preInstall = ''
> +    mkdir "$TMP/bin"
> +    for i in chown chgrp chmod; do
> +      echo '#!${stdenv.shell}' >> "$TMP/bin/$i"
> +      chmod +x "$TMP/bin/$i"
> +      PATH="$TMP/bin:$PATH"

Oops. Omitting causes the build to fail in install phase:
```
make  install-exec-hook
make[4]: Entering directory '/build/sympa-6.2.44/src/cgi'
chown sympa /nix/store/2yv66g71p9bmy7i1gxry4gvp25wl203y-sympa-6.2.44/bin/wwsympa-wrapper.fcgi
chown: invalid user: 'sympa'
make[4]: [Makefile:783: install-exec-hook] Error 1 (ignored)
chgrp sympa /nix/store/2yv66g71p9bmy7i1gxry4gvp25wl203y-sympa-6.2.44/bin/wwsympa-wrapper.fcgi
chgrp: invalid group: 'sympa'
make[4]: [Makefile:784: install-exec-hook] Error 1 (ignored)
chmod 6755 /nix/store/2yv66g71p9bmy7i1gxry4gvp25wl203y-sympa-6.2.44/bin/wwsympa-wrapper.fcgi
chmod: changing permissions of '/nix/store/2yv66g71p9bmy7i1gxry4gvp25wl203y-sympa-6.2.44/bin/wwsympa-wrapper.fcgi': Operation not permitted
```
