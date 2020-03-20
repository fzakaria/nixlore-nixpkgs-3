From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpsoffice: 11.1.0.9080 -> 11.1.0.9126
Date: Fri, 20 Mar 2020 23:19:43 +0000
Message-ID: <82408.rc395929195@nixpkgs.nixlore.dev>
In-Reply-To: <82408.patch.02f337ef1fde@nixpkgs.nixlore.dev>
References: <82408@nixpkgs.nixlore.dev> <82408.patch.02f337ef1fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82408#discussion_r395929195
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -77,18 +62,31 @@ stdenv.mkDerivation rec{
> [...]
>      # Avoid forbidden reference error due use of patchelf
>      rm -r *
> -    for i in wps wpp et wpspdf; do
> -      patchelf \
> -        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        --force-rpath --set-rpath "$(patchelf --print-rpath $prefix/office6/$i):${stdenv.cc.cc.lib}/lib64:${libPath}" \
> -        $prefix/office6/$i
> +    bins=$(find $prefix/office6 -maxdepth 1 -executable ! -type d|grep -v '.*\.so\.*')

Looks like you are reinventing `autoPatchelfHook` here https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/auto-patchelf.sh
