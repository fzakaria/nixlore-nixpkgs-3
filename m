From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Disable 2 failing tests on musl
Date: Mon, 28 Oct 2019 02:45:01 +0000
Message-ID: <72019.rc339387265@nixpkgs.nixlore.dev>
In-Reply-To: <72019.patch.09ffd7220722@nixpkgs.nixlore.dev>
References: <72019@nixpkgs.nixlore.dev> <72019.patch.09ffd7220722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72019#discussion_r339387265
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -110,6 +110,16 @@ let
> [...]
> +    preCheck =
> +      # On musl, comment skip the following tests, because they break due to
> +      #     ! ERROR:  could not load library "/build/postgresql-11.5/tmp_install/nix/store/...-postgresql-11.5-lib/lib/libpqwalreceiver.so": Error loading shared library libpq.so.5: No such file or directory (needed by /build/postgresql-11.5/tmp_install/nix/store/...-postgresql-11.5-lib/lib/libpqwalreceiver.so)
> +      # See also here:
> +      #     https://git.alpinelinux.org/aports/tree/main/postgresql/disable-broken-tests.patch?id=6d7d32c12e073a57a9e5946e55f4c1fbb68bd442
> +      if stdenv.hostPlatform.isMusl then ''
> +        sed -i -e 's/object_address//' src/test/regress/parallel_schedule
> +        sed -i -e 's/subscription//' src/test/regress/parallel_schedule

nitpick:
```
        substituteInPlace src/test/regress/parallel_schedule \
          --replace "subscription" "" \
          --replace "object_address" ""
```
