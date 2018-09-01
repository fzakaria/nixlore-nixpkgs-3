From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfs-cluster: init at v0.5.0
Date: Sat, 01 Sep 2018 12:29:45 +0000
Message-ID: <45818.rc214512629@nixpkgs.nixlore.dev>
In-Reply-To: <45818.patch.314d1fcdcb5b@nixpkgs.nixlore.dev>
References: <45818@nixpkgs.nixlore.dev> <45818.patch.314d1fcdcb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45818#discussion_r214512629
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-cluster/default.nix b/pkgs/applications/networking/ipfs-cluster/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "132whjyplcifq8747hcdrgbc0amhp618dg049jq5nyslcxfgdypm";
> +  };
> +
> +  preBuild = ''
> +    # fetchgx stores packages by their ipfs hash
> +    # this will rewrite github.com/ imports to gx/ipfs/
> +    cd go/src/${goPackagePath}
> +    ${gx-go}/bin/gx-go rewrite

This reference is incorrect when cross-building because we need `gx-go` to run during build. 
Instead, please add `nativeBuildInputs = [ gx-go ];` above and just write `gx-go` here (no absolute path).
