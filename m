From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mage: init at 1.7.1
Date: Sun, 23 Sep 2018 08:03:19 +0000
Message-ID: <46407.rc219691332@nixpkgs.nixlore.dev>
In-Reply-To: <46407.patch.eedd8ac1bbde@nixpkgs.nixlore.dev>
References: <46407@nixpkgs.nixlore.dev> <46407.patch.eedd8ac1bbde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46407#discussion_r219691332
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mage/default.nix b/pkgs/development/tools/build-managers/mage/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "magefile";
> +    repo = "mage";
> +    sha256 = "1870pgxsbhj54z8ks26pzidzsr2mfl1g226gw9j6s3xjdbbslylk";
> +  };
> +  
> +  # ex: from pkgs/development/tools/dep/default.nix
> +  # buildFlagsArray = ("-ldflags=-s -w -X main.commitHash=${rev} -X main.version=${version}");
> +  buildFlagsArray = ("-ldflags=-X github.com/magefile/mage/mage.gitTag=${rev}");

And use `version` here.
