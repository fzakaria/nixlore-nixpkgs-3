From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Sun, 28 Jul 2019 17:42:27 +0000
Message-ID: <65397.rc308011051@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.e39d7fab273e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308011051
X-GitHub-Login: dasJ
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

Move this one line lower. Also can't you just omit that?
