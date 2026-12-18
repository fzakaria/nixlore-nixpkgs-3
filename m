From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rea: 7.1.0 -> 7.2.0
Date: Fri, 18 Dec 2026 19:21:41 +0000
Message-ID: <601512.rc4982230579@nixpkgs.nixlore.dev>
In-Reply-To: <601512.rc4982226470@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev> <601512.rc4982226470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512#discussion_r4982230579
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218192141.NXcB2S34nBA10tGBbpXi-1BvWeEHEOIoMiKYU7CmzpQ@z>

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

Same as above.
