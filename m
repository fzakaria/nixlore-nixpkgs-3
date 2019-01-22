From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: Install systemd user unit files
Date: Tue, 22 Jan 2019 23:03:57 +0000
Message-ID: <54480.rc249996119@nixpkgs.nixlore.dev>
In-Reply-To: <54480.patch.4297e589d28f@nixpkgs.nixlore.dev>
References: <54480@nixpkgs.nixlore.dev> <54480.patch.4297e589d28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54480#discussion_r249996119
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
>      "--enable-drm=${if withDrm then "yes" else "no"}"
>      "--enable-quartz=${if withQuartz then "yes" else "no"}"
>      "--enable-corelocation=${if withCoreLocation then "yes" else "no"}"
> -  ];
> +  ] ++ stdenv.lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=\${out}/lib/systemd/user";

```suggestion
  ] ++ stdenv.lib.optional (stdenv.isLinux && useSystemd) "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user";
```
