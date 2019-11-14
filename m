From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 17:05:14 +0000
Message-ID: <73389.rc346435931@nixpkgs.nixlore.dev>
In-Reply-To: <73389.patch.6eb157a41b1a@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev> <73389.patch.6eb157a41b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389#discussion_r346435931
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  doCheck = true;
> +
> +  propagatedBuildInputs = [ 
> +    pycurl 
> +    six 
> +    libxml2Python
> +  ];

fix python2 build
```suggestion
  ] ++ lib.optionals isPy27 [ enum34 ];
```
