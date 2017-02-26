From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Sun, 26 Feb 2017 19:21:51 +0000
Message-ID: <20444.rc103113540@nixpkgs.nixlore.dev>
In-Reply-To: <20444.rc103110165@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.rc103110165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r103113540
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9761,6 +9761,10 @@ in
>  
>    leaps = callPackage ../development/tools/leaps { };
>  
> +  ### DEVELOPMENT / JAVA MODULES
> +
> +  javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });

This is what I get

```
~/dev/nixpkgs  java_packages ✗                                                                                                                                                      
▶ nix-build -A javaPackages.mavenHello_1_1 --show-trace
error: while evaluating the attribute ‘buildPhase’ of the derivation ‘maven-hello-1.1’ at /home/nequi/dev/nixpkgs/pkgs/development/java-modules/build-maven-package.nix:10:10:
while evaluating ‘optionalString’ at /home/nequi/dev/nixpkgs/lib/strings.nix:138:26, called from /home/nequi/dev/nixpkgs/pkgs/development/java-modules/build-maven-package.nix:24:7:
while evaluating ‘unique’ at /home/nequi/dev/nixpkgs/lib/lists.nix:432:12, called from /home/nequi/dev/nixpkgs/pkgs/development/java-modules/build-maven-package.nix:12:14:
while evaluating ‘flatten’ at /home/nequi/dev/nixpkgs/lib/lists.nix:90:13, called from /home/nequi/dev/nixpkgs/pkgs/development/java-modules/build-maven-package.nix:12:22:
while evaluating the attribute ‘mavenMinimal’ at /home/nequi/dev/nixpkgs/pkgs/development/java-modules/maven-minimal.nix:13:3:
while evaluating ‘flatten’ at /home/nequi/dev/nixpkgs/lib/lists.nix:90:13, called from /home/nequi/dev/nixpkgs/pkgs/development/java-modules/maven-minimal.nix:13:18:
while evaluating ‘concatMap’ at /home/nequi/dev/nixpkgs/lib/lists.nix:79:18, called from /home/nequi/dev/nixpkgs/lib/lists.nix:92:10:
while evaluating anonymous function at /home/nequi/dev/nixpkgs/lib/lists.nix:92:21, called from undefined position:
while evaluating ‘flatten’ at /home/nequi/dev/nixpkgs/lib/lists.nix:90:13, called from /home/nequi/dev/nixpkgs/lib/lists.nix:92:24:
while evaluating ‘mkAttrOverridable’ at /home/nequi/dev/nixpkgs/lib/customisation.nix:111:33, called from /home/nequi/dev/nixpkgs/lib/attrsets.nix:199:52:
value is a list while a set was expected
```
