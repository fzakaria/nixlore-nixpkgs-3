From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 06 May 2018 19:38:20 +0000
Message-ID: <40040.rc186300713@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#discussion_r186300713
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -69,8 +69,13 @@ rec {
>    cpuTypes = with significantBytes; setTypes types.openCpuType {
>      arm      = { bits = 32; significantByte = littleEndian; family = "arm"; };
>      armv5tel = { bits = 32; significantByte = littleEndian; family = "arm"; };
> +    armv6a   = { bits = 32; significantByte = littleEndian; family = "arm"; };

How are the R- and M- parts tested given that they probably don't run Linux at all or without a nommu-configured libc etc.?
