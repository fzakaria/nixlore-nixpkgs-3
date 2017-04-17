From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Mon, 17 Apr 2017 19:45:16 +0000
Message-ID: <24610.rc111805758@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110941524@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110941524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r111805758
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -26,101 +25,143 @@ rec {
> [...]
> -      netbsd =  { execFormat = elf; };
> -      none =    { execFormat = unknow; };
> -      openbsd = { execFormat = elf; };
> -      win32 =   { execFormat = pe; };
> -    };
> +  isKernel = x: isType "kernel" x
> +    && isExecFormat x.execFormat
> +    && all isKernelFamily (attrValues x.families);

Done
