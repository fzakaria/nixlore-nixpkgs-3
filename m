From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Mon, 30 Jul 2018 09:05:33 +0000
Message-ID: <44148.rc206061132@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc205970072@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc205970072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r206061132
X-GitHub-Login: Ekleog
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

Hmm, the issue is all the documentation online mentions only using `javac` for compiling (well, when there is any kind of documentation, that is), so I fear if we call it `javacardc` people will be lost… but maybe that's the least bad option? Having `javacardc` that would have both the right `CLASSPATH` and the right `-source 1.5 -target 1.5`…

Then, all tutorials online tell you to set the `CLASSPATH` and `-source 1.5 -target 1.5` by hand, so I wonder how far we should go from upstream for end-user convenience… I think for `CLASSPATH` given it's hidden somewhere in the store there's little room for argumentation, but for `-source`/`-target` I wonder.
