From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.14.0 -> 1.14.1
Date: Fri, 16 Nov 2018 19:55:43 +0000
Message-ID: <50437.rc234329812@nixpkgs.nixlore.dev>
In-Reply-To: <50437.patch.3e9e22ed190d@nixpkgs.nixlore.dev>
References: <50437@nixpkgs.nixlore.dev> <50437.patch.3e9e22ed190d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50437#discussion_r234329812
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
> @@ -4,17 +4,17 @@
> [...]
>    src_bin = fetchurl {
>      url = "http://www.makemkv.com/download/makemkv-bin-${ver}.tar.gz";
> -    sha256 = "1xm5pww6jf3m704y7d7nc2ni2a6ygxwb2c665agg2i059sppwz1f";
> +    sha256 = "1n4gjb1531gkvnjzipw63v3zdxmrq5nai9nn6m2ix3lskksjrrhp";
>    };
>  
>    src_oss = fetchurl {
>      url = "http://www.makemkv.com/download/makemkv-oss-${ver}.tar.gz";

```suggestion
    urls = [
      "http://www.makemkv.com/download/makemkv-oss-${ver}.tar.gz"
      "http://www.makemkv.com/download/old/makemkv-oss-${ver}.tar.gz"
    ];
```
