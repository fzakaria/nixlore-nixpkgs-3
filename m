From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Wed, 05 Jun 2019 05:58:21 +0000
Message-ID: <53515.c498949392@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-498949392
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into the same problem, some containers share a 3GB data file. In the generated tarball, they have the same hashes. But there is no layer sharing after a `docker load`, nor after `docker push`ing the resulting images to Docker Hub. Tested with the `device-mapper`, `overlay2`, and `zfs` storage drivers.
