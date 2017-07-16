From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Sun, 16 Jul 2017 15:02:59 +0000
Message-ID: <27194.rc127608839@nixpkgs.nixlore.dev>
In-Reply-To: <27194.rc126288143@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.rc126288143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r127608839
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/9.nix b/pkgs/development/compilers/openjdk/9.nix
> @@ -0,0 +1,255 @@
> [...]
> +      rm -rf $out/lib/openjdk/demo
> +      ${lib.optionalString minimal ''
> +        #TODO not present (until cp below?) rm $out/lib/openjdk/jre/lib/${architecture}/{libjsound,libjsoundalsa,libsplashscreen,libawt*,libfontmanager}.so
> +        #TODO ditto rm $out/lib/openjdk/jre/bin/policytool
> +        rm $out/lib/openjdk/bin/{policytool,appletviewer}
> +      ''}
> +
> +      # Copy the JRE to a separate output and setup fallback fonts

`policytool` and `jconsole` are both GUI apps that are part of the JDK, and the fonts looked fine to me in them.  I have not tested any other apps yet, but certainly will before removing the "WIP" from the title.  :)
