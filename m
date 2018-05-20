From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Sun, 20 May 2018 18:05:06 +0000
Message-ID: <40771.rc189466102@nixpkgs.nixlore.dev>
In-Reply-To: <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev> <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#discussion_r189466102
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/star/default.nix b/pkgs/tools/archivers/star/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/s-tar/files/${name}.tar.gz";
> +    sha256 = "1yii6p6x38r6w12s5yrdi08aij481jcg3xf8g738nmh0hqypbfl7";
> +  };
> +
> +  preConfigure = "rm configure";
> +  preBuild = "sed 's_/bin/__g' -i RULES/*";
> +  makeFlags = [ "DESTDIR=$(out)" "INS_BASE=/ install"];

```
  makeFlags = [ "GMAKE_NOWARN=true" ];
  installFlags = [ "DESTDIR=$(out)" "INS_BASE=/" ];
```
