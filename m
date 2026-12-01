From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ilspycmd: fix version scripts and enable tests
Date: Tue, 01 Dec 2026 15:27:09 +0000
Message-ID: <596145.rc4756481815@nixpkgs.nixlore.dev>
In-Reply-To: <596145.rc4756468205@nixpkgs.nixlore.dev>
References: <596145@nixpkgs.nixlore.dev> <596145.rc4756468205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596145#discussion_r4756481815
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201152709.S-P0VHOksUAlvwGLDG5bldQfcnhsbZrcv8SWskxlUgU@z>

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -77,9 +99,7 @@ buildDotnetModule.override
>            -e 's|-maxcpucount:"\$maxCpuFlag"||')"
>      '';
>  
> -    # due to the comments above in fetchFromGitHub, tests are now broken
> -    # reenable them when that's fixed
> -    # doCheck = true;
> +    doCheck = true;

just tested, checks don't run without this
