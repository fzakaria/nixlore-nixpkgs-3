From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 19 Nov 2020 18:11:11 +0000
Message-ID: <64319.rc527096160@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r527096160
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    "-I" "${unwrapped}/lib/clang/5.0.2/include"
> +  ];
> +
> +  # Autodetect the include paths for the compiler used to build Cling, in the same way Cling does at
> +  # https://github.com/root-project/cling/blob/master/lib/Interpreter/CIFactory.cpp#L108:L112
> +  # Note: it would be nice to put the compiler in Cling's PATH and let it do this by itself, but
> +  # unfortunately passing -nostdinc/-nostdinc++ disables Cling's autodetection logic.
> +  compilerIncludeFlags = runCommand "compiler-include-flags.txt" {} ''

```suggestion
  compilerIncludeFlags = runCommandNoCC "compiler-include-flags.txt" {} ''
```
