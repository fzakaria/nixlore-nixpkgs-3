From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Sun, 29 Jul 2018 11:31:31 +0000
Message-ID: <44148.rc205970072@nixpkgs.nixlore.dev>
In-Reply-To: <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.patch.bcf59b9b514b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r205970072
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      wrapProgram "$p" --set JAVA_HOME "${oraclejdk8}" --prefix CLASSPATH : "$out/api_export_files"
> +    done
> +
> +    makeWrapper "${oraclejdk8}/bin/javac" $out/bin/javac --prefix CLASSPATH : "$out/lib/api.jar"
> +    # TODO (question for the reviewer): The resulting javac can then be used with:
> +    #     javac -source 1.2 -target 1.2 myPackage/myApplet.java
> +    # Should I include the -source/-target arguments in this wrapper?
> +    # I'm thinking this may break unaware users just adding javacard-devkit to their env

If it's in the same environment as the JDK, it will collide with the `javac` from the JDK, but maybe it's a good idea to use a different name?
