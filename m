From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Sat, 04 Apr 2020 05:44:11 +0000
Message-ID: <84078.rc403429448@nixpkgs.nixlore.dev>
In-Reply-To: <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r403429448
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postPatch = '' patchShebangs . '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The command line catalog tool for your offline data";
> +    homepage = "https://github.com/deadc0de6/catcli";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ petersjt014 ];
> +    platforms = with platforms; [ x86_64-linux aarch64-linux i686-linux ];

Uusually it's fine to just leave this as:

```suggestion
    platforms = platforms.linux;
```
