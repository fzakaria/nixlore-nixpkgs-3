From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rea: 7.1.0 -> 7.2.0
Date: Fri, 18 Dec 2026 19:21:17 +0000
Message-ID: <601512.rc4982226470@nixpkgs.nixlore.dev>
In-Reply-To: <601512.patch.c24378ce6b0c@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev> <601512.patch.c24378ce6b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512#discussion_r4982226470
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218192117._QF9gND4SzPylTK4qT5LT4VYRUUa81BEfi-7_NxQhDU@z>

> diff --git a/pkgs/by-name/re/rea/darwin-helpers.nix b/pkgs/by-name/re/rea/darwin-helpers.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook preBuild
> +    swiftc -O -parse-as-library \
> +      bridge/process/ProcessRunTokenReader.swift \
> +      bridge/process/ProcessRunTokenReaderMain.swift \
> +      -o rea-process-token-reader
> +
> +    ln -s "$PWD/bridge/native/ReaNativeUI.swift" main.swift
> +    swiftc -O bridge/native/NativeUIChildren.swift \

```suggestion
    swiftc -target ${stdenv.hostPlatform.swift.triple} -O bridge/native/NativeUIChildren.swift \
```
