From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:34:50 +0000
Message-ID: <40758.rc189430126@nixpkgs.nixlore.dev>
In-Reply-To: <40758.rc189429656@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev> <40758.rc189429656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#discussion_r189430126
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1bn49a67m2ab0l9lq3zh2mfbbppmyg34klqi3069sjn6lg2hlajs";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  patchPhase = ''
> +    # Replace local imports so that go tools do not trip on them
> +    find . -name '*.go' -exec sed -i '/import (/,/)/s@"./@"${goPackagePath}/@' {} \;

I am pretty sure this has nothing to do with the issue. The problem is that `go build` and `go install` do not work with relative imports (e.g. https://stackoverflow.com/a/34854318/603094).

I tried `dep2nix` nevertheless and the only difference is the header line.
