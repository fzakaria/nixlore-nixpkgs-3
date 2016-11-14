From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-machine-kvm: init at master/37bb4cc67
Date: Mon, 14 Nov 2016 08:19:52 +0000
Message-ID: <20402.rc87753913@nixpkgs.nixlore.dev>
In-Reply-To: <20402.patch.22e1ed49860e@nixpkgs.nixlore.dev>
References: <20402@nixpkgs.nixlore.dev> <20402.patch.22e1ed49860e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20402#discussion_r87753913
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/docker-machine-kvm/default.nix b/pkgs/applications/networking/cluster/docker-machine-kvm/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, libvirt, libvirt-glib, kvm, docker-machine }:
> +
> +buildGoPackage rec {
> +    name = "docker-machine-kvm-${version}";
> +    version = "20160801-${stdenv.lib.strings.substring 0 7 rev}";

we usually prefer released versions instead of nightly builds.
To achieve it with golang just go to project directory and say:

```
git checkout v0.7.0
```

before building.
