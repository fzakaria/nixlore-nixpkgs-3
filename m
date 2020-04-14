From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 0.17.0 -> 0.18.0
Date: Tue, 14 Apr 2020 21:25:16 +0000
Message-ID: <84661.rc408445117@nixpkgs.nixlore.dev>
In-Reply-To: <84661.patch.85738f6dab02@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev> <84661.patch.85738f6dab02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661#discussion_r408445117
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
> @@ -1,23 +1,33 @@
> [...]
>    ];
>  
> +  checkPhase = ''
> +    PATH=$out/bin:$PATH pytest
> +  '';
> +
> +  # Hy does not include tests in the source distribution from PyPI, so skip testing.
> +  doCheck = false;

better than nothing, just ensure that it's not trivially broken
```suggestion
  # Hy does not include tests in the source distribution from PyPI, so only test executable.
  checkPhase = ''
    $out/bin/hy --help > /dev/null
  '';
```
