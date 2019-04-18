From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Thu, 18 Apr 2019 19:39:36 +0000
Message-ID: <59842.c484659277@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-484659277
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have added a `extraPythonPackages` to the `qgis` derivation to cover those use cases. If find that some required dependencies are missing, I will add them. If this is something that you need for custom plugins, I would recommend using a custom derivation:

```bash
$ nix-shell -p 'qgis.override { extraPythonPackages = (ps: [ ps.numpy ps.future ]);}'
```

We can for sure add a heavy version of qgis in all-packages.nix that will bring all the extra packages you would expect:

```nix
  qgis = …;
  qgisWithDeps = qgis.override { extraPythonPackages = (ps: [ ps.… ]); };
```

This will add nearly no load to hydra servers since qgis itsefl does not need to be rebuilt.
