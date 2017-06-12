From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Mon, 12 Jun 2017 17:51:17 +0000
Message-ID: <26021.rc121481183@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.4ac1901d54f4@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.4ac1901d54f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121481183
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -13,8 +14,8 @@ rec {
>      BigEndian    = { cpu = { significantByte = significantBytes.bigEndian; }; };
>      LittleEndian = { cpu = { significantByte = significantBytes.littleEndian; }; };
>  
> -    Unix         = { kernel = { families = { inherit (kernelFamilies) unix; }; }; };
>      BSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
> +    Unix         = [ BSD Linux SunOS Hurd Cygwin ];

Could you either remove the inner `rec` and do `with patterns;` here, or remove the existing `patterns.` below?
