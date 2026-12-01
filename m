From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Tue, 01 Dec 2026 06:40:13 +0000
Message-ID: <595266.rc4750243308@nixpkgs.nixlore.dev>
In-Reply-To: <595266.rc4743300924@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.rc4743300924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4750243308
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201064013.7H6KFkijmJL2tFBpCWLQoNxh1JbCMHzfjMUhLXs8iGs@z>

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

It comes from the gradle plugin, which hardcodes it: https://github.com/ATLauncher/gradle-macappbundle/blob/d22f8cdb94caa58578ae922fe6b48b11c2b3ee35/src/main/groovy/edu/sc/seis/macAppBundle/MacAppBundlePluginExtension.groovy#L229-L250

It runs while the plugin is being applied, before the macAppBundle {} block is read, which is why neither -x nor setting jreHome helps: https://github.com/ATLauncher/gradle-macappbundle/blob/d22f8cdb94caa58578ae922fe6b48b11c2b3ee35/src/main/groovy/edu/sc/seis/macAppBundle/MacAppBundlePlugin.groovy#L141

I didn't try patching it, but it seems like more trouble than it's worth: the plugin comes prebuilt from JitPack, so we'd have to package it ourselves, and both the ATLauncher fork and the original plugin haven't been updated since 2023/2024.

There's also a note in the plugin's README:

> Note I am no longer able to actively develop this project.
> 
> I will consider pull requests, but I believe that the Java world has changed significantly over the past several years, and this plugin may no longer be the recommended way to package a Java app for OSX. 

So I don't think we are missing much by skipping that plugin on darwin.

We could submit an upstream change later to drop our patch. I've done something similar with Vita3K. But a regular macOS setup doesn't hit this problem, so upstream may question why they need to carry it. Vita3K merged my patches for using system libraries, but questioned a macOS change that was only needed in the sandbox, so I kept that one as a nixpkgs patch rather than push it.
