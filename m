From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p pythonPackages.gdal` does not load gdal
Date: Tue, 13 Nov 2018 00:50:03 +0000
Message-ID: <50287.c438086153@nixpkgs.nixlore.dev>
In-Reply-To: <50287@nixpkgs.nixlore.dev>
References: <50287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50287#issuecomment-438086153
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to include python as well. For example:

```
$ nix-shell -p python3Packages.python python3Packages.gdal --run 'echo $PYTHONPATH'
/nix/store/rpyns4fjgvdwc2v81xjkyv6d0mz3q6ay-python3-3.6.6/lib/python3.6/site-packages:/nix/store/frqypc141wkph1hxq9ady8w3fwxhbdnd-gdal-2.3.2/lib/python3.6/site-packages:/nix/store/rpyns4fjgvdwc2v81xjkyv6d0mz3q6ay-python3-3.6.6/lib/python3.6/site-packages:/nix/store/frqypc141wkph1hxq9ady8w3fwxhbdnd-gdal-2.3.2/lib/python3.6/site-packages
```
