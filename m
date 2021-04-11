From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Sun, 11 Apr 2021 21:19:54 +0000
Message-ID: <87879.rc611247554@nixpkgs.nixlore.dev>
In-Reply-To: <87879.patch.f4fc277ba3d6@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev> <87879.patch.f4fc277ba3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#discussion_r611247554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -134,6 +161,9 @@ let
>        # "#!/usr/bin/env perl"
>      ''
>        substituteInPlace $out/bin/c_rehash --replace ${buildPackages.perl}/bin/perl "/usr/bin/env perl"
> +    '' + lib.optionalString (!static)
> +    ''
> +      openssldir=$out
>      '' +
>      ''

```suggestion
    '' + lib.optionalString (!static) ''
      openssldir=$out
    '' + ''
```
