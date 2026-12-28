From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] python3Packages.boost: build only boost::python
Date: Mon, 28 Dec 2026 18:26:59 +0000
Message-ID: <600851.rc5077360221@nixpkgs.nixlore.dev>
In-Reply-To: <600851.patch.9f2b9bb2cadf@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev> <600851.patch.9f2b9bb2cadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851#discussion_r5077360221
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228182659.DcuYnylUbWFIxZQfwsrvNX0YYQOkt_4vm1eHizqT5ws@z>

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -148,6 +148,7 @@ let
>      ++ lib.optional (link != "static") "runtime-link=${runtime-link}"
>      ++ lib.optional (variant == "release") "debug-symbols=off"
>      ++ lib.optional (toolset != null) "toolset=${toolset}"
> +    ++ lib.optional enablePython "--with-python" # this disable the build of other boost libs

Correct grammar in comment:
```suggestion
    ++ lib.optional enablePython "--with-python" # this disables the build of other boost libs
```

---

Another approach could be to replace the two `lib.optional` lines dealing with `enablePython` with the following:

```
b2Args = lib.concatStringsSep " " (
      [
        # other b2Args…
        "--with${lib.optionalString (!enablePython) "out"}-python"
      ]
```
