From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: parallel xz
Date: Tue, 14 Apr 2020 10:23:30 +0000
Message-ID: <85214.rc408029479@nixpkgs.nixlore.dev>
In-Reply-To: <85214.patch.894007763f77@nixpkgs.nixlore.dev>
References: <85214@nixpkgs.nixlore.dev> <85214.patch.894007763f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85214#discussion_r408029479
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -817,7 +817,7 @@ _defaultUnpack() {
>          case "$fn" in
>              *.tar.xz | *.tar.lzma | *.txz)
>                  # Don't rely on tar knowing about .xz.
> -                xz -d < "$fn" | tar xf -
> +                xz --threads=0 --decompress < "$fn" | tar xf -

Please
```suggestion
                xz --threads=${NIX_BUILD_CORES} --decompress < "$fn" | tar xf -
```
