From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Mon, 30 Nov 2026 19:01:33 +0000
Message-ID: <595266.rc4744015814@nixpkgs.nixlore.dev>
In-Reply-To: <595266.rc4743300924@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.rc4743300924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4744015814
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130190133.gV-jLDSoFuPc_JS9akXuJf1pFcLTuk7MCgTCT1HUf3U@z>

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

-x doesn't help: the plugin runs `/usr/libexec/java_home` while being applied. I tried your flags on aarch64-darwin and it fails with `jreHome not set and unable to find /usr/libexec/java_home`. Setting jreHome in the macAppBundle {} block fails the same way. Even without the sandbox it only works if a system JDK is installed, which is the opposite of what this PR is trying to do: build in the sandbox.

A nixpkgs-built .app works, via desktopToDarwinBundle like many other packages. I left it out because the package never had one, but I will include it and test while playing next.
