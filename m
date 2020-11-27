From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Fri, 27 Nov 2020 09:46:14 +0000
Message-ID: <84068.rc531489765@nixpkgs.nixlore.dev>
In-Reply-To: <84068.rc531474051@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.rc531474051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r531489765
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp scala-runner $out/lib
> +    ln -s $out/lib/scala-runner $out/bin/scala
> +    ln -s $out/lib/scala-runner $out/bin/scalac
> +    ln -s $out/lib/scala-runner $out/bin/scalap
> +    ln -s $out/lib/scala-runner $out/bin/scaladoc
> +  '';
> +
> +

what changed here? just removing the `set -x`? I guess that's a good idea.
