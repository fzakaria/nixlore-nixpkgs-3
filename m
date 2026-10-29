From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 29 Oct 2026 17:25:12 +0000
Message-ID: <571896.rc4415659384@nixpkgs.nixlore.dev>
In-Reply-To: <571896.patch.9fe2be79933d@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev> <571896.patch.9fe2be79933d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#discussion_r4415659384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029172512.9_lbDnbU6eW5rHCI-PAJUfQnSBw2R0sbSypKaypqLB8@z>

> diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
> @@ -100,8 +100,12 @@ stdenv.mkDerivation {
> [...]
> -    patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> -    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
> +    if [ -e ${buildType}/libEGL.so ]; then
> +      patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
> +    fi
> +    if [ -e ${buildType}/libGLESv2.so ]; then
> +      patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
> +    fi

We want to use a nix condition with lib.versionsAtLeast / lib.versionOlder here to earlier notice when something unexpected happens.
