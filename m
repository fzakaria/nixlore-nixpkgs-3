From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Wed, 27 May 2020 13:45:53 +0000
Message-ID: <87383.rc431142963@nixpkgs.nixlore.dev>
In-Reply-To: <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r431142963
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  rev = "d687a0f9aec634a808cfa0df4aecb06ab4f57732";
> +
> +  src = fetchFromGitHub {
> +    owner = "naggie";
> +    repo = "dstask";
> +    rev = "${version}";
> +    sha256 = "16z5zlfj955pzsj0l58835slvpchdaq2vbyx2fjzi6y9xn1z2nd1";
> +  };

```suggestion
  pname = "dstask";
  version = "0.18";
  rev = "d687a0f9aec634a808cfa0df4aecb06ab4f57732";

  src = fetchFromGitHub {
    owner = "naggie";
    repo = pname;
    rev = "v${version}";
    sha256 = "16z5zlfj955pzsj0l58835slvpchdaq2vbyx2fjzi6y9xn1z2nd1";
  };
```

`repo` is the same as `pname`

pkg versions shouldn't include "v"
(`buildFlagsArray` also needs updating)

~Does `rev` in `buildGoModule` do anything? I can't find it there & I've not seen it used before.~
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix
