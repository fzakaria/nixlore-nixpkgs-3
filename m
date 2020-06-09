From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Tue, 09 Jun 2020 05:42:36 +0000
Message-ID: <87258.rc437149898@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc432668687@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc432668687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r437149898
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  # Extract the Node.js source code which is used to compile packages with
> +  # native bindings
> +  nodeSources = runCommand "node-sources" {} ''
> +    tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
> +    mv node-* $out
> +  '';
> +
> +  nativeBuildInputs = [ nodejs yarn python pkgconfig zip makeWrapper git rsync ];

I decided to let it build with python3, as this is only build time dependency, so there should be no issues in runtime, and as long as it builds fine and works fine it's fine for me. Idk what issues vscode has with python3 or if documentation is up to date, but it works fine for us. If there are any issues in the future we can still switch it to python2.
