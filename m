From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 13:02:27 +0000
Message-ID: <83434.rc576805788@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc576743275@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc576743275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r576805788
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

I had a look at `pkgs/top-level/all-packages.nix` and it seems like things have changed (my bad :o):
```
  /* default JDK */

  jdk = jdk15;

  # Since the introduction of the Java Platform Module System in Java 9, Java
  # no longer ships a separate JRE package.
  #
  # If you are building a 'minimal' system/image, you are encouraged to use
  # 'jre_minimal' to build a bespoke JRE containing only the modules you need.
  #
  # For a general-purpose system, 'jre' defaults to the full JDK:
  jre = jdk15;
  jre_headless = jdk15_headless;

  jre_minimal = callPackage ../development/compilers/openjdk/jre.nix { };

  openjdk = openjdk15;
  openjdk_headless = openjdk15_headless;
```

Not sure if using `jre` (e.g. to make it explicit in the code) or `openjdk` is preferred but it doesn't change the result so it should be fine either way.

The manual doesn't seem to cover such details: https://nixos.org/manual/nixpkgs/unstable/#sec-language-java
But `--set JAVA_HOME ${jdk.home}` seems useful (the `.home` part).
