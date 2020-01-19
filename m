From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.denonavr: init at 0.7.10
Date: Sun, 19 Jan 2020 21:03:18 +0000
Message-ID: <78012.rc368322658@nixpkgs.nixlore.dev>
In-Reply-To: <78012.patch.ea4bf2625a4a@nixpkgs.nixlore.dev>
References: <78012@nixpkgs.nixlore.dev> <78012.patch.ea4bf2625a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78012#discussion_r368322658
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/denonavr/default.nix b/pkgs/development/python-modules/denonavr/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = version;
> +    sha256 = "078nhr69f68nfazhmkf2sl7wiadqx96a5ry3ziggiy1xs04vflj7";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  doCheck = true;
> +  checkInputs = [ tox ];

we don't need tox in nix, nix does that for us (abstracts over python version), instead:
```
  checkInputs = [ pytest ];
  checkPhase = ''
    pytest tests
  '';
```
