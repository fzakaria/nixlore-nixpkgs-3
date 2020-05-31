From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Sun, 31 May 2020 05:07:32 +0000
Message-ID: <87258.rc432910347@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc432668687@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc432668687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r432910347
X-GitHub-Login: lilyball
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

The [docs on building vscode](https://github.com/Microsoft/vscode/wiki/How-to-Contribute#build-and-run) say

> * [Python](https://www.python.org/downloads/release/python-2715/), at least version 2.7 (version 3 is _**not**_ supported)
>   * **Note:** Python 2.7 will be automatically installed for Windows users through installing `windows-build-tools` npm module (see below)

Curiously the Homebrew formula for code-server declares a dependency on python3.8. I think someone was confused though based on the above, and it probably only works because macOS still ships with python 2 (though it likely won’t in macOS 10.16).
