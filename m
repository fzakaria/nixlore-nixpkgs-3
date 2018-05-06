From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 06 May 2018 19:41:04 +0000
Message-ID: <40040.rc186300782@nixpkgs.nixlore.dev>
In-Reply-To: <40040.rc186300713@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev> <40040.rc186300713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#discussion_r186300782
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -69,8 +69,13 @@ rec {
>    cpuTypes = with significantBytes; setTypes types.openCpuType {
>      arm      = { bits = 32; significantByte = littleEndian; family = "arm"; };
>      armv5tel = { bits = 32; significantByte = littleEndian; family = "arm"; };
> +    armv6a   = { bits = 32; significantByte = littleEndian; family = "arm"; };

I merely wanted to use `gccCrossStageStatic`. This does allow gcc and binutils to configure.
