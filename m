From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Thu, 25 Jun 2020 11:21:37 +0000
Message-ID: <82305.rc445486477@nixpkgs.nixlore.dev>
In-Reply-To: <82305.patch.3ff2165d4d43@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev> <82305.patch.3ff2165d4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#discussion_r445486477
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  cmakeDir = "../drivers/xgl";
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/share/vulkan/icd.d
> +
> +    cp icd/amdvlk64.so $out/lib/
> +    cp ../drivers/AMDVLK/json/Redhat/amd_icd64.json $out/share/vulkan/icd.d/

```suggestion
install -Dm755 -t $out/lib icd/amdvlk64.so
install -Dm644 -t $out/share/vulkan/icd.d ../drivers/AMDVLK/json/Redhat/amd_icd64.json
```

Minus any path errors that I made ;).
