From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-router: init at 0.2.3
Date: Thu, 06 Dec 2018 00:53:50 +0000
Message-ID: <51445.rc239294869@nixpkgs.nixlore.dev>
In-Reply-To: <51445.rc239282865@nixpkgs.nixlore.dev>
References: <51445@nixpkgs.nixlore.dev> <51445.rc239282865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51445#discussion_r239294869
X-GitHub-Login: worldofpeace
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

We should simply describe it to the best of our abilities, and If the description provided by the authors is unclear it should be improved.

Usually the author provides a sufficient description so we don't need to create one entirely.
