From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Fri, 12 Oct 2018 09:24:28 +0000
Message-ID: <47967.rc224724044@nixpkgs.nixlore.dev>
In-Reply-To: <47967.patch.6124447a544f@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev> <47967.patch.6124447a544f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#discussion_r224724044
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  excludedPackages = "images/base/entrypoint";
> +
> +  outputs = [ "bin" "out" ];
> +
> +  meta = {
> +    description = "Kubernetes IN Docker - local clusters for testing Kubernetes";
> +    homepage = https://github.com/kubernetes-sigs/kind;
> +    maintainers = with stdenv.lib.maintainers; [ offline ];

Could be shortened to `with maintainers...`
