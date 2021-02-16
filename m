From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 11:13:43 +0000
Message-ID: <83434.rc576743275@nixpkgs.nixlore.dev>
In-Reply-To: <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r576743275
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    chmod +x $out/usr/share/cryptomator/cryptomator
> +    ln -s $out/usr/share/cryptomator/cryptomator $out/bin/cryptomator
> +
> +    wrapProgram "$out/usr/share/cryptomator/cryptomator" \
> +     --prefix PATH : "$out/usr/share/cryptomator/libs/:${lib.makeBinPath [ openjdk glib ]}" \
> +     --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fuse ]}" \
> +     --set JAVA_HOME "$openjdk"

Does `"$openjdk"` even work here (quoted and `$openjdk` normally shouldn't be set though I'm not familiar with our Java abstractions). Maybe this was supposed to be `${openjdk}`.

Also: I'd expect that OpenJDK is only a build-time dependency and the JRE is enough during run-time but in this case I wouldn't object to using OpenJDK, at least for now (seems like packaging this was already painful enough).
