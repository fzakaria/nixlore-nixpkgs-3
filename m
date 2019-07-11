From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pydot_ng: fix graphviz path and tests (fixes #64461)
Date: Thu, 11 Jul 2019 16:34:50 +0000
Message-ID: <64462.rc302638857@nixpkgs.nixlore.dev>
In-Reply-To: <64462.patch.3c8fc7e68259@nixpkgs.nixlore.dev>
References: <64462@nixpkgs.nixlore.dev> <64462.patch.3c8fc7e68259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64462#discussion_r302638857
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch b/pkgs/development/python-modules/pydot_ng/0001-graphviz_path.patch
> @@ -0,0 +1,130 @@
> [...]
> +-            '/opt/local/bin',
> +-            '/opt/bin', '/sw/bin', '/usr/share',
> +-            '/Applications/Graphviz.app/Contents/MacOS/'):
> +-
> +-        progs = __find_executables(path)
> +-        if progs is not None:
> +-            return progs
> ++    progs = __find_executables(NIX_GRAPHVIZ_PATH)

```suggestion
+    progs = __find_executables(@graphviz@)
```

`substituteAll` will replace this
