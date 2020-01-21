From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Tue, 21 Jan 2020 02:13:03 +0000
Message-ID: <78011.rc368783840@nixpkgs.nixlore.dev>
In-Reply-To: <78011.patch.b43ea90e704a@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev> <78011.patch.b43ea90e704a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#discussion_r368783840
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexwebsocket/default.nix b/pkgs/development/python-modules/plexwebsocket/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jjlawren";
> +    repo = "python-plexwebsocket";
> +    rev = "v${version}";
> +    sha256 = "1sy9khxksimcmdvghg1ksk65mkiihjvhi7m7ms2kzmy7mrg3s3i7";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];

do you mind just adding this to each package

```suggestion
  propagatedBuildInputs = [ aiohttp ];
  
  # package does not include tests
  doCheck = false;
  
  # at least guarantee the module can be imported
  pythonImportsCheck = [
    "plexwebsocket"
  ];
```

at least we will know if the module will be imported
