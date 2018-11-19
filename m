From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 21:33:14 +0000
Message-ID: <48423.rc234789363@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.7df55477fd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234789363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp ${src} $out/bin/bees-service-wrapper
> +      ln -s ${bees}/bin/beesd $out/bin/beesd
> +      wrapProgram $out/bin/bees-service-wrapper \
> +        --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils utillinux btrfs-progs ]} \
> +        --set beesd_bin "${bees}/lib/bees/bees"
> +    '';

```nix
runCommand "bees-service-${version}" {
  buildInputs = [ makeWrapper ];
} ''
  ln -s ${bees}/bin/beesd $out/bin/beesd
  makeWrapper ${./bees-service-wrapper} $out/bin/bees-service-wrapper \
    --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils utillinux btrfs-progs ]} \
    --set beesd_bin "${bees}/lib/bees/bees"
''
```
