From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domoticz: 2026.4 -> 2027.1
Date: Sat, 02 Jan 2027 13:49:50 +0000
Message-ID: <610385.rc5122656527@nixpkgs.nixlore.dev>
In-Reply-To: <610385.r6590316642@nixpkgs.nixlore.dev>
References: <610385@nixpkgs.nixlore.dev> <610385.r6590316642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610385#discussion_r5122656527
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102134950.o3JPLPJ6VBirYz4ddV4GBxJDeSveF6WdO-fibELgtCk@z>

> diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
> @@ -17,26 +17,26 @@
> [...]
> +    hash = "sha256-zkfrp4eyxdpm5BSzll29oWof6e5qT5YxaPrkxD2/kNo=";
>      fetchSubmodules = true;
>    };
>  
>    buildInputs = [
>      openssl
> -    python3
> +    python315

Not blocking: perhaps don't make this change, and instead add something like the below immediately after the function arguments?

```nix
let
  python3 = python315;
in
```

This also provides a better place (in my opinion) to put a comment explaining why we're using this particular Python version.

Alternatively, that might be a good location for more complex future-proofing logic, e.g.:

```nix
let
  # We require at least python 3.15, so use that until the default is higher.
  python = if lib.versionAtLeast python3.version "3.15" then python3 else python315;
in 
stdenv.mkDerivation (finalAttrs: {
  buildInputs = [
    # ...
    python
  ];
  # ...
})
