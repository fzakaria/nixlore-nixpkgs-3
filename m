From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Openafs security updates
Date: Wed, 17 Oct 2018 15:41:46 +0000
Message-ID: <48571.c430680306@nixpkgs.nixlore.dev>
In-Reply-To: <48571@nixpkgs.nixlore.dev>
References: <48571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48571#issuecomment-430680306
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For zfs we usually have no the upper bound if there is no known incompatibility and set it as build errors appear. This means in nixos unstable we sometimes propagate build errors to the users, if we are not marking incompatibilities fast enough. Not sure if it is the best approach. I suppose when somebody actively test the latest kernel with a third-party modules then disabling newer kernels proactively is better because the maintainer would test it before. When we do not have such a maintainer not having the upper bound is better because then the build errors become also apparent in hydra and we can fix it before a release.
