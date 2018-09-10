From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add bazel_jdk10 variant
Date: Mon, 10 Sep 2018 14:01:54 +0000
Message-ID: <46465.rc216332869@nixpkgs.nixlore.dev>
In-Reply-To: <46465.patch.d1818ad6b10e@nixpkgs.nixlore.dev>
References: <46465@nixpkgs.nixlore.dev> <46465.patch.d1818ad6b10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46465#discussion_r216332869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -190,7 +192,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin
>      mv output/bazel $out/bin
> -    wrapProgram "$out/bin/bazel" --set JAVA_HOME "${jdk}"
> +    wrapProgram "$out/bin/bazel" --set JAVA_HOME "${runJdk}"

I wonder if you should use `--set-default` here? Then every user could also just set `JAVA_HOME` instead of having to compile there own bazel version (for example `oraclejdk`).
