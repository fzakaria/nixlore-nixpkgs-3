From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Mon, 30 Nov 2026 17:59:23 +0000
Message-ID: <595266.rc4743300924@nixpkgs.nixlore.dev>
In-Reply-To: <595266.patch.85af12b22c93@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.patch.85af12b22c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4743300924
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130175923.lPEJQvg8nE20wM0XidefNToM-XheqhyDX_uo6RVY_kE@z>

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -40,7 +40,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      # Launch4j does not publish the Linux workdir artifact selected on aarch64.
>      # Nixpkgs only needs the cross-platform jar, so remove the Windows exe task.
>      ./remove-launch4j.patch
> -  ];
> +  ]
> +  # the app bundle plugin looks up /usr/libexec/java_home when applied on macOS,
> +  # nixpkgs only builds the jar
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ ./remove-macappbundle.patch ];

1. Can we instead patch it such that the bundle does something nixpkgs-compatible instead of dropping the entire task?
2. If we have to stick with this, then can we instead do something like:
   ```nix
   gradleFlags = [ "-x" "createApp" "-x" "createDmg" "-x" "createMacApp" "-x" "downloadNewerUniversalJavaApplicationStub" ];
   ```
