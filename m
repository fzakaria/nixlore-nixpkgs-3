From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 16:40:54 +0000
Message-ID: <53839.rc247318271@nixpkgs.nixlore.dev>
In-Reply-To: <53839.rc247312350@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev> <53839.rc247312350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#discussion_r247318271
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/marvin/default.nix b/pkgs/applications/science/chemistry/marvin/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +  installPhase = ''
> +    cp -r pkg/* $out
> +    mkdir $out/share/applications -p
> +    mkdir $out/share/pixmaps
> +    mkdir $out/bin
> +    ln -sf $out/opt/chemaxon/marvinsuite/bin/msketch $out/bin/msketch
> +    ln -sf $out/opt/chemaxon/marvinsuite/bin/mview $out/bin/mview

It still does not work for me in an empty PATH.
```
[nix-shell:~/.cache/nix-review/pr-53839]$ PATH= $buildInputs/bin/mview
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 362: basename: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 363: dirname: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 378: dirname: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 379: basename: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 66: expr: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 67: expr: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 81: awk: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 82: rm: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 83: mv: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 85: sed: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 88: chmod: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 66: expr: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 67: expr: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 81: awk: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 82: rm: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 83: mv: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 85: sed: No such file or directory
/nix/store/vs9h3hws3slbrliryxi80abmf48dws4j-marvin-19.1.0/opt/chemaxon/marvinsuite/bin/mview: line 88: chmod: No such file or directory
No suitable Java Virtual Machine could be found on your system.
The version of the JVM must be at least 1.8.
Please define INSTALL4J_JAVA_HOME to point to a suitable JVM.
```
You probably need to add something like `--prefix PATH : ${makeBinPath [ coreutils awk sed ]}`.
And the INSTALL4J_JAVA_HOME thing does not seem to work.
By the way, I find strange that a startup wrapper needs rm...
