From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Mon, 26 Nov 2018 22:01:02 +0000
Message-ID: <50218.rc236444069@nixpkgs.nixlore.dev>
In-Reply-To: <50218.rc236068999@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.rc236068999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r236444069
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +    name = "gvisor-build-dependencies-${version}";
> +
> +    # The actual source
> +    src = patchedSource;
> +
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "0430pn3q71r6pyxq32k2n1zhnp9hvs5mizvw3zy6zwrsv3fchdb6";

@andrew-d Hashes are not corrects:(
Let me know if https://gist.github.com/nlewo/bbd43f6a7c985e6d70402ac55a439116 helps you: there are hashes of the resulting build temporary directory (`nix-store -rK ...`).
