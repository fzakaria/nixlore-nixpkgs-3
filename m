From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Fri, 09 Feb 2018 02:28:46 +0000
Message-ID: <34647.rc167126177@nixpkgs.nixlore.dev>
In-Reply-To: <34647.rc167119235@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.rc167119235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r167126177
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    pycparser
> +
> +    pkgconfig
> +    dotnetbuildhelpers
> +    clang
> +
> +    NUnit360
> +    UnmanagedExports127

NUnit360 is for unit tests run after the build. clang and pycparser are used to generate some cs interop files at build time and  `UnmanagedExports127` is a dependency for one of the csharp projet. `pythonnet` would have barked when used if any of those were missing (csharp should have been propagated binput while UnmanagedExports should have been put alongside its dependendant .net exe in the install location and there aren't any installed .net exe.
