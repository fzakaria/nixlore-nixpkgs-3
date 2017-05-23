From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 23 May 2017 13:54:41 +0000
Message-ID: <26021.rc117997545@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.4ac1901d54f4@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.4ac1901d54f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r117997545
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -71,7 +71,7 @@ rec {
>    kernels = with execFormats; with kernelFamilies; setTypesAssert "kernel"
>      (x: isExecFormat x.execFormat && all isKernelFamily (attrValues x.families))
>    {
> -    cygwin  = { execFormat = pe;      families = { inherit /*unix*/ windows-nt; }; };
> +    cygwin  = { execFormat = pe;      families = { inherit unix windows-nt; }; };

Could also add cygwin support per-package, but it seems to be that cygwin is as unixy as the others here.
