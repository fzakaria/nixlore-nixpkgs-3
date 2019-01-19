From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdmfec: init at 1.0
Date: Sat, 19 Jan 2019 21:49:39 +0000
Message-ID: <54342.rc249258508@nixpkgs.nixlore.dev>
In-Reply-To: <54342.patch.d5fca98fcd4b@nixpkgs.nixlore.dev>
References: <54342@nixpkgs.nixlore.dev> <54342.patch.d5fca98fcd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54342#discussion_r249258508
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vdmfec/default.nix b/pkgs/applications/backup/vdmfec/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    url = "http://deb.debian.org/debian/pool/main/v/vdmfec/${name}.orig.tar.gz";
> +    sha256 = "1phb1qax5adkcdiy4q18814yc86ayfsm6318arlcxdd2g2rnsjz4";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A program that adds error correction blocks";
> +    maintainers = [ maintainers.ar1a ];
> +    license = licenses.gpl2;

```suggestion
    license = with licenses; [ gpl2 /* for vdmfec */ bsd2 /* for fec */ ];
```
