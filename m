From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Sat, 11 Jan 2020 21:52:02 +0000
Message-ID: <75755.rc365543978@nixpkgs.nixlore.dev>
In-Reply-To: <75755.patch.ffa5aa7d510d@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev> <75755.patch.ffa5aa7d510d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#discussion_r365543978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/manta/default.nix b/pkgs/applications/science/biology/manta/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ zlib python2 ];
> +  postFixup = ''
> +    pushd $out/lib/python
> +    sed -i 's|/usr/bin/env python2|${python2}/bin/python|' makeRunScript.py
> +    rm makeRunScript.pyc
> +    echo "import makeRunScript" | python2

generally written as:
```suggestion
    python -c 'import makeRunScript"
```
