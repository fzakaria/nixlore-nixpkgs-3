From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 03 Sep 2019 08:34:15 +0000
Message-ID: <56411.rc320151610@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc319734835@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc319734835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r320151610
X-GitHub-Login: spacekookie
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

~~Considering that you need to wrap most commands for their paths to work anyway, I don't really see a point to making this a list to pass args to a script.~~

~~You can already just put your script into `cmd` (like `echo "hello"` or something) and that works.~~

Actually nevermind, I misunderstood what you mean. I changed the interface of ociTools to be a list, but not the railcar one (which I really don't want to change)
