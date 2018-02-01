From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charliecloud: init at 0.2.2
Date: Thu, 01 Feb 2018 20:50:35 +0000
Message-ID: <34484.rc165483457@nixpkgs.nixlore.dev>
In-Reply-To: <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
References: <34484@nixpkgs.nixlore.dev> <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34484#discussion_r165483457
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> + srcs = 
> +    [ (fetchurl {
> +         url = "https://github.com/hpc/charliecloud/archive/v${version}.tar.gz";
> +         sha256 = "0djq3j6q7zj4ignf1b87k64bg4h5aw8l0mxnshagsaskwvmhakpi";
> +       })
> +      (fetchurl {
> +         url = "https://github.com/sstephenson/bats/archive/v${bats_version}.tar.gz";

`bats` is already available in nixpkgs. Would it be possible to use?
