From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: init at 0.27.2
Date: Sun, 11 Mar 2018 12:22:19 +0000
Message-ID: <33460.rc173652438@nixpkgs.nixlore.dev>
In-Reply-To: <33460.rc169165584@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev> <33460.rc169165584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460#discussion_r173652438
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    mkdir -p $out/share/java
> +    ln -s $jar $out/share/java/metabase.jar
> +    makeWrapper ${jre}/bin/java $out/bin/metabase --add-flags "-jar $out/share/java/metabase.jar"

Thanks a lot for your explanation! :heart: I decided to stick with the verbose approach because it is more common.

> Not important, but I wonder if creating the dir/symlink is necessary; what if you just pass `-jar $jar`?

Fixed.
