From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Mon, 29 May 2017 17:55:21 +0000
Message-ID: <26214.rc118971083@nixpkgs.nixlore.dev>
In-Reply-To: <26214.patch.812346c9c9d3@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev> <26214.patch.812346c9c9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#discussion_r118971083
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  patchPhase = ''
> +    patchPath() {
> +      find . -type f -exec sed -e "s|$1|$2|g" -i {} \;
> +    }
> +
> +    pushd google_compute_engine
> +
> +    patchPath /bin/systemctl /var/run/current-system/sw/bin/systemctl

don't understand motivation behind patchPath vs patchShebangs with proper links into store &c.
