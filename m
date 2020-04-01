From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Wed, 01 Apr 2020 21:13:43 +0000
Message-ID: <83219.rc401913174@nixpkgs.nixlore.dev>
In-Reply-To: <83219.rc398123342@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev> <83219.rc398123342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#discussion_r401913174
X-GitHub-Login: Frostman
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

I've tested and seems like it works correctly, so, we can keep as it was before.
