From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Sat, 31 Aug 2019 19:56:16 +0000
Message-ID: <56411.rc319734835@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.841387671e50@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.841387671e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r319734835
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +        namespaces = map (type: { inherit type; }) [ "pid" "network" "mount" "ipc" "uts" ];
> +      };
> +
> +      root = { path = "rootfs"; inherit readonly; };
> +
> +      process = {
> +        user = { uid = 0; gid = 0; };
> +        args = [ cmd.outPath ];

I'd like to be able to have more than one element here, so I don't have to generate a shell script to pass args.
