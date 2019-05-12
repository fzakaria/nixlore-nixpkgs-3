From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitstatus: init at 20190506
Date: Sun, 12 May 2019 04:03:45 +0000
Message-ID: <61116.rc283118433@nixpkgs.nixlore.dev>
In-Reply-To: <61116.rc283085925@nixpkgs.nixlore.dev>
References: <61116@nixpkgs.nixlore.dev> <61116.rc283085925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61116#discussion_r283118433
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0jbdrgl62x6j920h72n2q6304fb6gdgnmllpv4aa76m13b9qhgq6";
> +  };
> +
> +  buildInputs = [ (callPackage ./romkatv_libgit2.nix {}) ];
> +  installPhase = ''
> +    install -Dm755 gitstatusd $out/bin/gitstatusd
> +    install -Dm444 gitstatus.plugin.zsh $out
> +    sed -i "s|local daemon.*|local daemon=$out/bin/gitstatusd|" $out/gitstatus.plugin.zsh

done
