From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 09:31:14 +0000
Message-ID: <605737.rc5014773336@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.eff508f92cff@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.eff508f92cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014773336
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222093114.P-st7ZNGz1vR47eyUBe4ef2c1uA8B4ptke7JPBm-BI0@z>

> diff --git a/pkgs/by-name/ta/tangled-spindle/package.nix b/pkgs/by-name/ta/tangled-spindle/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sqlite
> +  ];
> +
> +  # hydrant-ffi is a static library whose own dependencies are left to the final link.
> +  # Its sha2-asm objects lack a .note.GNU-stack section, which would otherwise give ELF
> +  # binaries an executable stack and make thread creation fail under MemoryDenyWriteExecute
> +  env.CGO_LDFLAGS =
> +    "-lcrypto-awslc -lzstd" + lib.optionalString stdenv.hostPlatform.isElf " -Wl,-z,noexecstack";

```suggestion
  env.CGO_LDFLAGS = toString ([
    "-lcrypto-awslc"
    "-lzstd"
  ] ++ lib.optionals stdenv.hostPlatform.isElf [
    "-Wl,-z,noexecstack"
  ]);
```

in my opinion more readable this way, but feel free to ignore
