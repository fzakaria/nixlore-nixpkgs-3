From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 23:43:17 +0000
Message-ID: <75592.rc357872730@nixpkgs.nixlore.dev>
In-Reply-To: <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev> <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#discussion_r357872730
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -82,10 +87,17 @@ pkgs.stdenv.mkDerivation {
> [...]
> +      fsck.ext4 -n -f ./$img
> +
> +      if [ ${builtins.toString compressImage} ]; then
> +        echo "Compressing image"
> +        zstd -v ./$img -o $out
> +      else
> +        cp ./$img $out
> +      fi

I'm not sure it warrants a change, but the condition could have been handled nix-side

```
${if compressImage then ''
  echo "Compressing image"
  zstd -v ./$img -o $out
'' else ''
  cp ./$img $out
''}
```
