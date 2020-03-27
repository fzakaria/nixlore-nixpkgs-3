From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Fri, 27 Mar 2020 16:48:42 +0000
Message-ID: <83219.rc399402798@nixpkgs.nixlore.dev>
In-Reply-To: <83219.rc398123342@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev> <83219.rc398123342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#discussion_r399402798
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm2/default.nix b/pkgs/applications/networking/cluster/helm2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "helm";
> +    rev = "v${version}";
> +    sha256 = "16hbwmgq14g28r9s0ipnpiqlppyh57yrcqcspmj05vrf9jsg5vwj";
> +  };
> +  modSha256 = "0618zzi4x37ahsrazsr82anghhfva8yaryzb3p5d737p3ixbiyv8";
> +
> +  subPackages = [ "cmd/helm" ];
> +  buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version}" ];

I've ported this one from the nixpkgs git history. Helm 2 was built this way before, but it probably makes sense to update it as well as the version.
