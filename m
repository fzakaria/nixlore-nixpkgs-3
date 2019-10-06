From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatter: init at 0.3.0
Date: Sun, 06 Oct 2019 20:07:48 +0000
Message-ID: <70512.rc331807801@nixpkgs.nixlore.dev>
In-Reply-To: <70512.patch.d51e0597dacd@nixpkgs.nixlore.dev>
References: <70512@nixpkgs.nixlore.dev> <70512.patch.d51e0597dacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70512#discussion_r331807801
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/formatter/default.nix b/pkgs/applications/misc/formatter/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      ext4 = "${e2fsprogs}/bin/mkfs.ext4";
> +      exfat = "${exfat}/bin/mkexfatfs";
> +      fat = "${dosfstools}/bin/mkfs.fat";
> +      ntfs = "${ntfs3g}/bin/mkntfs";

```suggestion
      ntfs = "${ntfs3g}/bin/mkfs.ntfs";
```
