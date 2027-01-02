From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blood: init at 0.0.30
Date: Sat, 02 Jan 2027 14:14:30 +0000
Message-ID: <610538.rc5122747373@nixpkgs.nixlore.dev>
In-Reply-To: <610538.patch.0d88c6351a94@nixpkgs.nixlore.dev>
References: <610538@nixpkgs.nixlore.dev> <610538.patch.0d88c6351a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610538#discussion_r5122747373
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102141430.gVbZEQWjCefyPaxb-4BouXMeHel6R-4lMtipJrQZOeQ@z>

> diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +        --set-default BLOOD_CC ${lib.getExe llvmPackages.clang} \
> +        --suffix PATH : ${toolchainPath}${darwinWrapperFlags}
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;

Additionally, you'll need to add `doCheck = true;`.
