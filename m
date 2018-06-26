From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: Don't hardcode build tools
Date: Tue, 26 Jun 2018 11:49:51 +0000
Message-ID: <42552.rc198113161@nixpkgs.nixlore.dev>
In-Reply-To: <42552.rc198111845@nixpkgs.nixlore.dev>
References: <42552@nixpkgs.nixlore.dev> <42552.rc198111845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42552#discussion_r198113161
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -114,11 +114,10 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  # Bazel expects gcc and java to be in the path.
>    installPhase = ''
>      mkdir -p $out/bin
>      mv output/bazel $out/bin
> -    wrapProgram "$out/bin/bazel" --prefix PATH : "${lib.makeBinPath [ stdenv.cc jdk ]}"
> +    wrapProgram "$out/bin/bazel" --set JAVA_HOME "${jdk}"

Ah sorry I'm silly, this is for the `JAVA_HOME` used to run Bazel, not the one used to build java projects with Bazel.
