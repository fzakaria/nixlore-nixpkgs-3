From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt: init at 2016-1-17 (last official stable)
Date: Mon, 05 Mar 2018 17:57:55 +0000
Message-ID: <36343.rc172273905@nixpkgs.nixlore.dev>
In-Reply-To: <36343.patch.96a3f1b54670@nixpkgs.nixlore.dev>
References: <36343@nixpkgs.nixlore.dev> <36343.patch.96a3f1b54670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36343#discussion_r172273905
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/soulseekqt/default.nix b/pkgs/applications/networking/p2p/soulseekqt/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      sha256 = "05l3smpdvw8xdhv4v8a28j0yi1kvzhrha2ck23g4bl7x9wkay4cc";
> +    };
> +  }.${stdenv.hostPlatform.system}
> +    or (throw "unsupported system: ${stdenv.system}"));
> +
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  libPath = stdenv.lib.makeLibraryPath

Not required by the builder also.
