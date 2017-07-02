From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 02 Jul 2017 12:11:17 +0000
Message-ID: <25955.rc125181746@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r125181746
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +        silver-searcher
> +        texinfoInteractive
> +      ];
> +      pathsToLink = [ "/share/man" "/share/doc" "/share/info" "/bin" "/etc" ];
> +      extraOutputsToInstall = [ "man" "doc" "info" ];
> +      postBuild = ''
> +          if [ -x $out/bin/install-info -a -w $out/share/info ]; then
> +            shopt -s nullglob

This is documentation, not a course in how to program shell, so please rewrite the code such that it doesn't need this.
