From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatter: init at 0.3.0
Date: Sun, 06 Oct 2019 20:08:09 +0000
Message-ID: <70512.rc331807817@nixpkgs.nixlore.dev>
In-Reply-To: <70512.patch.d51e0597dacd@nixpkgs.nixlore.dev>
References: <70512@nixpkgs.nixlore.dev> <70512.patch.d51e0597dacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70512#discussion_r331807817
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/formatter/default.nix b/pkgs/applications/misc/formatter/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    sha256 = "145742dk16736zxj30rzn61h4k0xpggfsbqkxllxd302mgbmxlzq";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      ext4 = "${e2fsprogs}/bin/mkfs.ext4";
> +      exfat = "${exfat}/bin/mkexfatfs";

```suggestion
      exfat = "${exfat}/bin/mkfs.exfat";
```
