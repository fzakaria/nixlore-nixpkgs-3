From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-router: init at 0.2.3
Date: Thu, 06 Dec 2018 10:26:51 +0000
Message-ID: <51445.rc239399774@nixpkgs.nixlore.dev>
In-Reply-To: <51445.rc239282865@nixpkgs.nixlore.dev>
References: <51445@nixpkgs.nixlore.dev> <51445.rc239282865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51445#discussion_r239399774
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube-router/default.nix b/pkgs/applications/networking/cluster/kube-router/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ${goPackagePath}/pkg/cmd.version=${version}
> +    -X
> +    ${goPackagePath}/pkg/cmd.buildDate=Nix
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.kube-router.io/";
> +    description = "Kube-router, a turnkey solution for Kubernetes networking.";

@worldofpeace Like this one better? :) ac429c295fb9a4e84ace8521c15443dea344f6a1
