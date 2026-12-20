From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mount_cd9660: init at v0
Date: Sun, 20 Dec 2026 05:34:28 +0000
Message-ID: <498037.rc4991558733@nixpkgs.nixlore.dev>
In-Reply-To: <498037.patch.f56c672df2b3@nixpkgs.nixlore.dev>
References: <498037@nixpkgs.nixlore.dev> <498037.patch.f56c672df2b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498037#discussion_r4991558733
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_cd9660.nix
> @@ -0,0 +1,13 @@
> [...]
> +  libkiconv,
> +}:
> +mkDerivation {
> +  path = "sbin/mount_cd9660";
> +  extraPaths = [ "sbin/mount" ];
> +  buildInputs = [ libkiconv ];
> +
> +  meta.platforms = lib.platforms.freebsd;

`meta.platforms` is redundant since `mkDerivation` already sets it

also set license as upstream https://github.com/freebsd/freebsd-src/blob/release/15.0.0/sbin/mount_cd9660/mount_cd9660.c

```suggestion
  meta.license = lib.licenses.bsd3;
```
