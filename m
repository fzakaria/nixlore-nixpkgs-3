From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add bazel_jdk10 variant
Date: Mon, 10 Sep 2018 15:16:37 +0000
Message-ID: <46465.rc216361868@nixpkgs.nixlore.dev>
In-Reply-To: <46465.rc216332869@nixpkgs.nixlore.dev>
References: <46465@nixpkgs.nixlore.dev> <46465.rc216332869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46465#discussion_r216361868
X-GitHub-Login: uri-canva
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

This is from the point of view of using Nix as a package manager through profiles, rather than using nix-shell or NixOS.
