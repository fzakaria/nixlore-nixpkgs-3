From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcstool: init at 0.1.31
Date: Tue, 19 Sep 2017 01:09:50 +0000
Message-ID: <29533.rc139577464@nixpkgs.nixlore.dev>
In-Reply-To: <29533.patch.62a884e0c70e@nixpkgs.nixlore.dev>
References: <29533@nixpkgs.nixlore.dev> <29533.patch.62a884e0c70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29533#discussion_r139577464
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +    propagatedBuildInputs = with python35Packages; [ pyyaml ];
> +    src = fetchurl {
> +        url = "mirror://pypi/v/vcstool/${name}-${version}.tar.gz";
> +        sha256 = "0n2zkvy2km9ky9lljf1mq5nqyqi5qqzfy2a6sgkjg2grvsk7abxc";
> +    };
> +
> +    meta = with stdenv.lib; {

A maintainer must be set, did you want to maintain this?
