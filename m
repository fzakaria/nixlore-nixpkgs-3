From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.getmac: init at 0.8.2
Date: Sun, 19 Jan 2020 21:08:06 +0000
Message-ID: <78015.rc368323020@nixpkgs.nixlore.dev>
In-Reply-To: <78015.patch.9b42ec29087d@nixpkgs.nixlore.dev>
References: <78015@nixpkgs.nixlore.dev> <78015.patch.9b42ec29087d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78015#discussion_r368323020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "GhostofGoes";
> +    repo = "getmac";
> +    rev = version;
> +    sha256 = "08d4iv5bjl1s4i9qhzf3pzjgj1rgbwi0x26qypf3ycgdj0a6gvh2";
> +  };
> +
> +  doCheck = true;
> +  checkInputs = [ pytest ];

  pulled from their tox.ini, but we aren't too concerned about coverage and a few other metrics:

```suggestion
  checkInputs = [ pytest ];
  checkPhase = ''
    pytest
  '';
```
```
