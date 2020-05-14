From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Thu, 14 May 2020 03:37:09 +0000
Message-ID: <87653.rc424852338@nixpkgs.nixlore.dev>
In-Reply-To: <87653.rc424828171@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.rc424828171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424852338
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    installShellFiles # Install completions post-install
> +  ];
> +
> +  preBuild = ''
> +    # Check the rusty_v8 lib downloaded matches the Cargo.lock file
> +    rusty_v8_ver="$(grep 'name = "rusty_v8"' -A 1 Cargo.lock | grep "version =" | cut -d\" -f2)"
> +    if [ "$rusty_v8_ver" != "${rustyV8Ver}" ]; then
> +      printf "%s\n%s\n%s\n" 2>&1 \

I've moved it to the following:

```sh
printf "%s\n" >&2 \
  "version mismatch between 'rusty_v8' in Cargo.lock and downloaded library:" \
  "  wanted: ${rustyV8Lib.meta.version}" \
  "  got:    $rusty_v8_ver"
```

My wanted and got were the wrong way around :sweat: 
Now pulls version directly from the lib (added `meta = { inherit version; };` to it's `fetchurl`)
The repeating `%s\n`s were superfluous.
The error msg and format are now more consistent with some of the other mismatch logs

```ini
# fetchgit example output:
hash mismatch in fixed-output derivation '/nix/store/mm332zdbgmmlvf14522af59nzidnry20-source':
  wanted: sha256:0qqsnbndb0p20w1rnglpv03b9l6iwm6vbwxzikd7fl2kvzxz5z3m
  got:    sha256:0k8mqy1hf9hkp60jhd0x4z814y36g51083b3r7prc69ih2523hd1

# previous output:
rusty_v8 version in Cargo.lock doesn't match downloaded release
Wanted: 0.4.2
Got:    0.4.1

# new output:
version mismatch between 'rusty_v8' in Cargo.lock and downloaded library:
  wanted: 0.4.1
  got:    0.4.2
```
