From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pandas: parallelize build
Date: Sat, 21 Mar 2020 11:57:22 +0000
Message-ID: <83004.c602034017@nixpkgs.nixlore.dev>
In-Reply-To: <83004@nixpkgs.nixlore.dev>
References: <83004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83004#issuecomment-602034017
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Find it a bit weird that the most recent hydra build with this patch still took an hour. https://hydra.nixos.org/build/115172163 (There seems to be a lot of variance in build time however)

Another factor is the tests, which are still serial. Its possible to parallelize them too with `pytest_xdist` (and there's some documentation regarding that for pandas), but that has a higher risk of introducing failures. I decided to only parallelize the build for now, since one can just disable the checks when frequent  rebuilds are needed.
