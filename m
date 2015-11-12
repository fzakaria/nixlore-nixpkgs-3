From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scikitlearn: fails to build since openblas update
Date: Thu, 12 Nov 2015 13:36:51 +0000
Message-ID: <10983.c156104624@nixpkgs.nixlore.dev>
In-Reply-To: <10983@nixpkgs.nixlore.dev>
References: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983#issuecomment-156104624
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Segmentation faults with OpenBLAS are usually caused by using `openblas` instead of `openblasCompat` or vice versa. Packages that can use any BLAS implementation usually need `openblasCompat`, whereas packages that need OpenBLAS specifically usually need `openblas`. The first thing I would try is switching out the OpenBLAS build.
