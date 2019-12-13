From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-gui: 1.4.0 -> 1.6.5
Date: Fri, 13 Dec 2019 19:14:34 +0000
Message-ID: <75546.rc357792465@nixpkgs.nixlore.dev>
In-Reply-To: <75546.patch.bc5f25a71411@nixpkgs.nixlore.dev>
References: <75546@nixpkgs.nixlore.dev> <75546.patch.bc5f25a71411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75546#discussion_r357792465
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jd-gui/default.nix b/pkgs/tools/security/jd-gui/default.nix
> @@ -1,56 +1,49 @@
> [...]
> +      ./gradlew --no-daemon --init-script ${gradleInit} jar
> +    '';
> +
> +    installPhase = "cp build/libs/${pname}-${version}.jar $out";
> +
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "flat";
> +    outputHash = "16wh7cmkhi305i3x3l8qkmcy9z9l67q3rqaxdsy96gih9gbmmzb5";

This seems a bit flacky. Does it not break the checksum, when a new javac changes the way the byte code is compiled?
