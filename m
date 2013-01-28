From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plone2nix.py, and generating expressions for other large python programs
Date: Mon, 28 Jan 2013 23:00:18 +0000
Message-ID: <283.c12810520@nixpkgs.nixlore.dev>
In-Reply-To: <283@nixpkgs.nixlore.dev>
References: <283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283#issuecomment-12810520
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's a hack to buildout so that it recognizes packages in PYTHONPATH:

sed -i "s/return (stdlib, site_paths)/return (stdlib, sys.path)/g" src/zc/buildout/easy_install.py
