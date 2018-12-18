From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: init at v0.4.0
Date: Tue, 18 Dec 2018 17:50:57 +0000
Message-ID: <52441.rc242639455@nixpkgs.nixlore.dev>
In-Reply-To: <52441.rc242633057@nixpkgs.nixlore.dev>
References: <52441@nixpkgs.nixlore.dev> <52441.rc242633057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52441#discussion_r242639455
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buildkit/default.nix b/pkgs/development/tools/buildkit/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildGoPackage rec {
> +  name = "buildkit${version}";
> +  version = "0.3.3";
> +  rev = "v${version}";
> +
> +  goPackagePath = "github.com/moby/buildkit";
> +  subPackages = [ "cmd/buildctl" "cmd/buildkitd" ];

Ah good point @marsam :+1:
