From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Thu, 19 Dec 2019 04:58:25 +0000
Message-ID: <74893.c567333278@nixpkgs.nixlore.dev>
In-Reply-To: <74893@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#issuecomment-567333278
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the overrides attr is to allow for people to create a new python package set when wrapping an application like with [azure-cli](https://github.com/NixOS/nixpkgs/blob/f2b55f28271c6c93e54d0025b9291ac37f2e7e2e/pkgs/tools/admin/azure-cli/python-packages.nix#L43)

If this did happen, then it would probably involve merging https://github.com/NixOS/nixpkgs/pull/67422 and using the overrideScope to create new package sets were `withMklSupport = true`

```
  # definition in top-level/python-packages.nix
  pkgsMkl = self.overrideScope( self: super: { withMklSupport = true; });
```
```
  # usage
  propagatedBuildInputs = with python.pkgs.pkgsMkl [ numpy pandas ];
```

the overrideScope is also nice, because the overlay construct allows for composition
```
  # usage
  propagatedBuildInputs = with python.pkgs.pkgsCuda.pkgsMkl [ tensorflow pandas ];
```

and, we  would get a tensoflow-gpu package from it

Edit: cc @Infinisil thoughts?
