From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:10:17 +0000
Message-ID: <40758.rc189429656@nixpkgs.nixlore.dev>
In-Reply-To: <40758.patch.388b21436a56@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev> <40758.patch.388b21436a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#discussion_r189429656
X-GitHub-Login: lukateras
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

I think you've used the wrong tool to generate `deps.nix`. Try dep2nix: https://github.com/nixcloud/dep2nix
