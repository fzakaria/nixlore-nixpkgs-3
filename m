From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmPackages.graalvm-ce-musl: limit platforms to linux x86_64
Date: Fri, 11 Dec 2026 16:08:50 +0000
Message-ID: <600616.rc4890370090@nixpkgs.nixlore.dev>
In-Reply-To: <600616.patch.bc9d3facefe5@nixpkgs.nixlore.dev>
References: <600616@nixpkgs.nixlore.dev> <600616.patch.bc9d3facefe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600616#discussion_r4890370090
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211160850.82wmhCsD4K8yDoBnmVwo7Ii0km74iHb3JppGH49o6WA@z>

> diff --git a/pkgs/by-name/jf/jfmt-java/package.nix b/pkgs/by-name/jf/jfmt-java/package.nix
> @@ -75,6 +75,7 @@ maven_4.buildMavenPackage (finalAttrs: {
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ britter ];
>      mainProgram = "jfmt";
> -    platforms = lib.platforms.linux;
> +    # Error: The musl libc is not supported for target architecture 'aarch64'. Currently, only AMD64 is supported.

```suggestion
    # musl libc used by graalvm-ce-musl is only supported for target architecture 'x86_64-linux'.
```
