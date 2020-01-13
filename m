From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.poetry: Inherit package from top-level
Date: Mon, 13 Jan 2020 16:16:43 +0000
Message-ID: <77629.c573743634@nixpkgs.nixlore.dev>
In-Reply-To: <77629@nixpkgs.nixlore.dev>
References: <77629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77629#issuecomment-573743634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Poetry provides a custom installer that will install poetry isolated from the rest of your system by vendorizing its dependencies. This is the recommended way of installing poetry.

Their installer installs poetry with deps in a separate location. After that, you will manage your envs entirely using poetry, so there will be no mixing with packages provided differently. 

> Using pip to install poetry is also possible.
> Be aware, however, that it will also install poetry's dependencies which might cause conflicts.

This is how we install things in `python-packages.nix`, all packages need to be compatible. This of course makes it very challenging due to the shear amount of dependencies `poetry` itself has. Ideally, the `poetry` build system would be separated from the `poetry` application, but from a UI POV that's exactly what is not done.
