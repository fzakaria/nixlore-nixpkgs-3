From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr3_5: make code generation reproducible
Date: Wed, 16 Dec 2026 08:12:33 +0000
Message-ID: <582738.rc4942634934@nixpkgs.nixlore.dev>
In-Reply-To: <582738.rc4934546531@nixpkgs.nixlore.dev>
References: <582738@nixpkgs.nixlore.dev> <582738.rc4934546531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582738#discussion_r4942634934
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
> @@ -4,16 +4,25 @@
> [...]
> +  jdk8,
>    jre,
> +  runCommand,
> +  temurin-bin-8,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

Thanks for reviewing, I agree with your suggestion. I've updated the PR!!!
