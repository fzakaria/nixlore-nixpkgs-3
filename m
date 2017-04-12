From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Platform normalization
Date: Wed, 12 Apr 2017 07:11:01 +0000
Message-ID: <24610.rc111077998@nixpkgs.nixlore.dev>
In-Reply-To: <24610.rc110941524@nixpkgs.nixlore.dev>
References: <24610@nixpkgs.nixlore.dev> <24610.rc110941524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24610#discussion_r111077998
X-GitHub-Login: nbp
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

yes, please.
