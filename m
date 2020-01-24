From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safety: init at 1.8.5
Date: Fri, 24 Jan 2020 00:21:05 +0000
Message-ID: <78258.rc370422776@nixpkgs.nixlore.dev>
In-Reply-To: <78258.patch.c4a81ddbc60a@nixpkgs.nixlore.dev>
References: <78258@nixpkgs.nixlore.dev> <78258.patch.c4a81ddbc60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78258#discussion_r370422776
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # Inpure integration tests
> +  doCheck = false;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06bvn7m3xlfvw0l6ydm3b503ycsvj120sq7kkcayaa86j3xgv980";
> +  };

usually src is order immediately after version. E.g:
```

  pname = "dparse";
  version = "0.4.1";

  src = fetchPypi {
    inherit pname version;
    sha256 = "06bvn7m3xlfvw0l6ydm3b503ycsvj120sq7kkcayaa86j3xgv980";
  };
...
```
