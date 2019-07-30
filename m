From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Tue, 30 Jul 2019 23:03:35 +0000
Message-ID: <65391.rc308979759@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r308979759
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unity3d/base.nix b/pkgs/development/tools/unity3d/base.nix
> @@ -0,0 +1,150 @@
> [...]
> +  ] ++ extraLibs;
> +  libPath64 = lib.makeLibraryPath libs64;
> +  libPath32 = lib.makeLibraryPath [ gcc_32bit.cc ];
> +  binPath = lib.makeBinPath [ nodejs gnutar ];
> +  preloadLibsString = lib.optionalString (lib.length preloadLibs > 0) (":" + builtins.concatStringsSep ":" preloadLibs);
> +
> +in stdenv.mkDerivation rec {
> +  name = "unity-editor-${version}";

```suggestion
  pname = "unity-editor";
```
