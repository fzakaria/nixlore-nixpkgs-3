From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jump: init at 0.23.0
Date: Wed, 01 May 2019 16:17:36 +0000
Message-ID: <60631.rc280123804@nixpkgs.nixlore.dev>
In-Reply-To: <60631.patch.730da939b085@nixpkgs.nixlore.dev>
References: <60631@nixpkgs.nixlore.dev> <60631.patch.730da939b085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60631#discussion_r280123804
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/jump/default.nix b/pkgs/tools/system/jump/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  modSha256 = "1fzsm85c31vkdw80kijxmjhk8jyhjz8b21npgks2qrnizhm6iaf8";
> +
> +  outputs = [ "out" "man"];
> +  postInstall = ''
> +    install -D --mode=444 man/j.1 man/jump.1 -t $man/man/man1/
> +
> +    # generate completion scripts for jump
> +    export HOME=$(mktemp -d)

If `HOME` is really required, please set it to $NIX_BUILD_TOP instead. See https://github.com/NixOS/nixpkgs/blob/0a1ed299f443f31bd5d0b849540002a5f15104c1/pkgs/build-support/build-bazel-package/default.nix#L22 for an example.
