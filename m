From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Tue, 09 Apr 2019 18:38:09 +0000
Message-ID: <59225.rc273645079@nixpkgs.nixlore.dev>
In-Reply-To: <59225.patch.d180cb98503d@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev> <59225.patch.d180cb98503d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#discussion_r273645079
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -86,7 +86,7 @@ rec {
>      i486     = { bits = 32; significantByte = littleEndian; family = "x86"; };
>      i586     = { bits = 32; significantByte = littleEndian; family = "x86"; };
>      i686     = { bits = 32; significantByte = littleEndian; family = "x86"; };
> -    x86_64   = { bits = 64; significantByte = littleEndian; family = "x86"; };
> +    x86_64   = { bits = 64; significantByte = littleEndian; family = "x86"; arch = "x86-64"; };

https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html I think GCC also wants `armv7-a` etc.
