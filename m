From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial ghidra-9.0
Date: Wed, 13 Mar 2019 14:08:36 +0000
Message-ID: <56959.c472436630@nixpkgs.nixlore.dev>
In-Reply-To: <56959@nixpkgs.nixlore.dev>
References: <56959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56959#issuecomment-472436630
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

> On Mar 13, 2019, at 09:37, deliciouslytyped <notifications@github.com> wrote:
>
> @Mic92 I think that link will expire so here's the snippet for posterity ```nix
> {pkgs ? import (
> builtins.fetchGit { #need jdk11, just the latest nixpkgs at the time
> url = https://github.com/nixos/nixpkgs/;
> rev = "5d3fd3674a66c5b1ada63e2eace140519849c967";
> }
> ) {}}:
> with pkgs;
> stdenv.mkDerivation {
> name = "ghidra";
> version = "";
> 
> src = fetchurl {
>   url = "https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip";
>   sha256 = "1cnngzy1rpf9bmglff7zarm3lzybggl2zca826xwvpmr4j8d4r9v";
>   };
> 
> nativeBuildInputs = [ makeWrapper autoPatchelfHook unzip ];
> propagatedBuildInputs = [ pkgs.jdk11 stdenv.cc.cc.lib linux-pam ];
> 
> installPhase = ''
>   mkdir -p $out
>   cp -r ./ $out
> 
>   wrapProgram "$out"/ghidraRun --prefix PATH : "${jdk}/bin/"
>   '';
> }
> I ran the coreutils cat binary through the automatic analysis and everything seemed to work with autoPatchelfHook, before that the decompiler was complaining (which is fine given that its an ELF).
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
