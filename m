From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Tue, 09 Jun 2020 02:31:15 +0000
Message-ID: <87258.rc437103568@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc432668687@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc432668687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r437103568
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

Ok, I can change to python2 explicitly and try to rebuild.

Is putting it in attribute set preffered way? The issue is when you want to override for example:

```
code-server.override { python2 = python3; }
```

instead of:

```
code-server.override { python = python3; }
```

The first one feels wierd, so that's my issue with putting in package itself.
