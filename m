From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline: Don't attempt to check for broken wcwidth
Date: Mon, 08 Jan 2018 07:54:15 +0000
Message-ID: <33576.rc160086726@nixpkgs.nixlore.dev>
In-Reply-To: <33576.patch.dc8bd43249e0@nixpkgs.nixlore.dev>
References: <33576@nixpkgs.nixlore.dev> <33576.patch.dc8bd43249e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33576#discussion_r160086726
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
>  
>    patchFlags = "-p0";
>  
> +  configureFlags =
> +    stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
> +    [ # This test requires running target code

should be "host", fixing
