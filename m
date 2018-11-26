From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantomatic: init at 0.7
Date: Mon, 26 Nov 2018 18:36:36 +0000
Message-ID: <51064.rc236376517@nixpkgs.nixlore.dev>
In-Reply-To: <51064.patch.583911a0b2bb@nixpkgs.nixlore.dev>
References: <51064@nixpkgs.nixlore.dev> <51064.patch.583911a0b2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51064#discussion_r236376517
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/quantomatic/default.nix b/pkgs/applications/science/physics/quantomatic/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    mkdir -p $out/libexec/quantomatic
> +    cp $src $out/libexec/quantomatic/quantomatic.jar
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/quantomatic --add-flags "-jar $out/libexec/quantomatic/quantomatic.jar"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A piece of software for reasoning about monoidal theories; in particular, quantum information processing.";

```suggestion
    description = "A piece of software for reasoning about monoidal theories; in particular, quantum information processing";
```
