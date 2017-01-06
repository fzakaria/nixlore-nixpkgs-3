From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GIMP on Darwin (use Quartz)
Date: Fri, 06 Jan 2017 00:17:50 +0000
Message-ID: <20658.rc94880158@nixpkgs.nixlore.dev>
In-Reply-To: <20658.patch.21143cc000c7@nixpkgs.nixlore.dev>
References: <20658@nixpkgs.nixlore.dev> <20658.patch.21143cc000c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20658#discussion_r94880158
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gtk-mac-bundler/default.nix b/pkgs/development/tools/gtk-mac-bundler/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "gtk-mac-bundler";
> +    rev = "bundler-${version}";
> +    sha256 = "1kyyq2hc217i5vhbfff0ldgv0r3aziwryd1xlck5cw3s6hgskbza";
> +  };
> +
> +  installPhase = ''
> +  	mkdir -p $out/bin
> +    sed "s,@PATH@,$out/share,g" < gtk-mac-bundler.in > $out/bin/gtk-mac-bundler

You can replace variables like that with [substitute](http://nixos.org/nixpkgs/manual/#ssec-stdenv-functions), perhaps that's a little bit nicer.

```
substitute gtk-mac-bundler.in $out/bin/gtk-mac-bundler \
  --subst-var-by PATH $out/share
```
