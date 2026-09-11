From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Fri, 11 Sep 2026 07:18:22 +0000
Message-ID: <561191.rc3986791254@nixpkgs.nixlore.dev>
In-Reply-To: <561191.rc3983521641@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.rc3983521641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r3986791254
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260911071822.mM2z3l6aCVZ9Sc6_pFWJhhvLu9dVCZWrtDXY6Evyry0@z>

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,236 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/share/theia-ide
> +    cp -vr applications/electron/dist/linux*-unpacked/resources $out/share/theia-ide
> +
> +    # patch redhat.java plugin with a jdk from nixpkgs
> +    pluginDir=$out/share/theia-ide/resources/app/plugins/redhat.java/extension
> +    if [ -d "$pluginDir" ]; then

Good point, it should always exist. This was already in #442375, didn't think to check this. I removed the `if`.
