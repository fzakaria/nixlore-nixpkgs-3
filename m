From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jre8: minimize minimal build and add more GUI dependencies to the regular one
Date: Sat, 08 Oct 2016 04:13:41 +0000
Message-ID: <19167.rc82495266@nixpkgs.nixlore.dev>
In-Reply-To: <19167.patch.a15c9433376c@nixpkgs.nixlore.dev>
References: <19167@nixpkgs.nixlore.dev> <19167.patch.a15c9433376c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19167#discussion_r82495266
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4875,6 +4876,9 @@ in
>    jre8 = lib.setName "openjre-${lib.getVersion pkgs.openjdk8.jre}"
>      (lib.addMetaAttrs { outputsToInstall = [ "jre" ]; }
>        (openjdk8.jre // { outputs = [ "jre" ]; }));
> +  jre8_headless = lib.setName "openjre-${lib.getVersion pkgs.openjdk8.jre}-headless"
> +    (lib.addMetaAttrs { outputsToInstall = [ "jre" ]; }
> +      ((openjdk8.override { minimal = true; }).jre // { outputs = [ "jre" ]; }));

It made an error in darwin. Simply adding an attribute 'minimal' to 'openjdk-darwin' seems to fix (#19348), but I am not sure if it makes sense at all since I am not familiar with jdk.
