From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Sat, 08 Jul 2017 19:06:53 +0000
Message-ID: <27194.rc126288143@nixpkgs.nixlore.dev>
In-Reply-To: <27194.patch.e170187df12a@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.patch.e170187df12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r126288143
X-GitHub-Login: 0xABAB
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

Does this mean you haven't tested this with a real application? I.e., that it shows attractive fonts.
