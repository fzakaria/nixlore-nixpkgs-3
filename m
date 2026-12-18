From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rea: 7.1.0 -> 7.2.0
Date: Fri, 18 Dec 2026 19:20:59 +0000
Message-ID: <601512.rc4982223208@nixpkgs.nixlore.dev>
In-Reply-To: <601512.patch.c24378ce6b0c@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev> <601512.patch.c24378ce6b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512#discussion_r4982223208
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218192059.hrFr7kZ-ss6xZYFNagj4L3_Fuij1ccwKPU9tzd1JxGU@z>

> diff --git a/pkgs/by-name/re/rea/darwin-helpers.nix b/pkgs/by-name/re/rea/darwin-helpers.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [ swift ];
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    swiftc -O -parse-as-library \

```suggestion
    swiftc -O -parse-as-library -target ${stdenv.hostPlatform.swift.triple} \
```
Otherwise, this will build the helpers for the macOS version of the build machine.
