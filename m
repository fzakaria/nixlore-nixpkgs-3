From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 17:03:39 +0000
Message-ID: <48843.rc227482012@nixpkgs.nixlore.dev>
In-Reply-To: <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev> <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#discussion_r227482012
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -1,24 +1,47 @@
> [...]
> +  configureFlags =
> +       optional (!withJitterEntropy) "--disable-jitterentropy"
> +    ++ optional (!withNistBeacon) "--without-nistbeacon"
> +    ++ optional (!withGcrypt) "--without-libgcrypt";
> +
> +  buildInputs = [ libsysfs ]
> +    ++ optional withJitterEntropy [ jitterentropy ]
> +    ++ optional withGcrypt [ libgcrypt ]

```suggestion
    ++ optional withGcrypt [ libgcrypt.dev ]
```

Otherwise the headers are not found during configurePhase
