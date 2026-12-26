From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood-for-transmission: 1.0.1 -> 2.0.0
Date: Sat, 26 Dec 2026 09:28:37 +0000
Message-ID: <607556.rc5059846586@nixpkgs.nixlore.dev>
In-Reply-To: <607556.patch.f359e32b7fb0@nixpkgs.nixlore.dev>
References: <607556@nixpkgs.nixlore.dev> <607556.patch.f359e32b7fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607556#discussion_r5059846586
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226092837.ak_n5wY8DhX-dD_OrHQtxBTuuVMHn6VW_JCmvmhHdqc@z>

> diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
> @@ -8,23 +8,23 @@
> [...]
> -    hash = "sha256-c1K7ldraw9lzVtABz39B9569jHEuo6N3Iy8aCCfBOXE=";
> +    hash = "sha256-OQm9w3XGQ5BfDf+nzUGTe7HkNXsk/5+k3aozZ/OxO3E=";
>    };
>  
> -  npmDepsHash = "sha256-yD9VwnAqE+k2/Z60YdJD6F1f4Cn3fcROCTopDq+DUWU=";
> +  npmDepsHash = "sha256-pAA29TRPRZ5u49q7JqG7VuMIDAxRMVXmQCI2ChRFLxI=";
>  
>    strictDeps = true;

I noticed that Settings > About lists `Flood for Transmission: development version`. Manually setting the `VERSION` environment variable ([read here][1], IIUC) during the build fixed it for me (it now shows `Flood for Transmission: 2.0.0` with a working hyperlink):

```suggestion

  env.VERSION = finalAttrs.src.tag;

```

[1]: https://github.com/johman10/flood-for-transmission/blob/d5fddbf550c4f6beafc5ead5891bccdcf4275db5/src/components/Modal/Settings/pages/About.svelte#L7
