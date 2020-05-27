From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Wed, 27 May 2020 16:09:44 +0000
Message-ID: <87383.rc431265578@nixpkgs.nixlore.dev>
In-Reply-To: <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev> <87383.patch.036eb89f1658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#discussion_r431265578
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dstask/default.nix b/pkgs/applications/misc/dstask/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "16z5zlfj955pzsj0l58835slvpchdaq2vbyx2fjzi6y9xn1z2nd1";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  buildFlagsArray = [ ''-ldflags=-w -s
> +    -X "github.com/naggie/dstask.VERSION=${version}"

I should have included this in the original suggestion. I made it needlessly difficult :sweat_smile: 
```suggestion
    -X "github.com/naggie/dstask.VERSION=v${version}"
```
